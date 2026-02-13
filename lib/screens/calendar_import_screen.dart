import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/settings_provider.dart';
import 'package:intl/intl.dart';
import '../services/ics_service.dart';
import '../services/handball_net_scraper.dart';
import '../models/match.dart' as model;
import '../database/database.dart';
import '../providers/database_provider.dart';
import 'package:drift/drift.dart' as drift;
import 'package:uuid/uuid.dart';

class CalendarImportScreen extends ConsumerStatefulWidget {
  const CalendarImportScreen({super.key});

  @override
  ConsumerState<CalendarImportScreen> createState() => _CalendarImportScreenState();
}

class _CalendarImportScreenState extends ConsumerState<CalendarImportScreen> {
  final _urlController = TextEditingController();
  final _icsService = IcsService();
  
  bool _isLoading = false;
  List<ParsedMatch> _previewMatches = [];
  String? _error;

  // Selected "My Team" to determine Home/Away
  String? _myTeamName; 

  @override
  void dispose() {
    _urlController.dispose();
    super.dispose();
  }

  Future<void> _loadPreview() async {
    final url = _urlController.text.trim();
    if (url.isEmpty) return;

    setState(() {
      _isLoading = true;
      _error = null;
      _previewMatches = [];
    });

    try {
      // 1. Fetch ICS
      var matches = await _icsService.fetchAndParseIcs(url);
      
      // 2. Try to fetch results from web if we have a team ID
      final scraper = HandballNetScraper();
      final teamId = scraper.extractTeamIdFromUrl(url);
      
      if (teamId != null) {
        // Fetch web results
        final webResults = await scraper.fetchTeamSchedule(teamId);
        
        if (webResults.isNotEmpty) {
           // Merge: For each ICS match without a score, try to find a web result
           final merged = <ParsedMatch>[];
           for (final m in matches) {
             if (m.homeScore == null && m.awayScore == null) {
               // Look for match on same day (approx)
               final candidate = webResults.where((w) => 
                  w.date.year == m.date.year && 
                  w.date.month == m.date.month && 
                  w.date.day == m.date.day).firstOrNull;
               
               if (candidate != null && candidate.homeScore != null) {
                 merged.add(ParsedMatch(
                   uid: m.uid,
                   date: m.date,
                   homeTeam: m.homeTeam,
                   awayTeam: m.awayTeam,
                   location: m.location,
                   description: m.description,
                   homeScore: candidate.homeScore,
                   awayScore: candidate.awayScore,
                 ));
                 continue;
               }
             }
             merged.add(m);
           }
           matches = merged;
        }
      }

      setState(() {
        _previewMatches = matches;
        if (matches.isNotEmpty) {
           // Auto-detect common team name
           _myTeamName = _detectCommonTeam(matches);
        }
      });
    } catch (e) {
      setState(() => _error = e.toString());
    } finally {
      setState(() => _isLoading = false);
    }
  }

  String? _detectCommonTeam(List<ParsedMatch> matches) {
    if (matches.isEmpty) return null;
    final counts = <String, int>{};
    for (var m in matches) {
      counts[m.homeTeam] = (counts[m.homeTeam] ?? 0) + 1;
      counts[m.awayTeam] = (counts[m.awayTeam] ?? 0) + 1;
    }
    // Return the team that appears most often (likely "My Team")
    var sorted = counts.entries.toList()..sort((a, b) => b.value.compareTo(a.value));
    if (sorted.isNotEmpty) return sorted.first.key;
    return null;
  }

  Future<void> _import() async {
    if (_previewMatches.isEmpty) return;
    
    final db = DatabaseProvider.of(context);
    final myTeamId = ref.read(homeTeamIdProvider).valueOrNull;

    int importedCount = 0;

    setState(() => _isLoading = true);

    try {
      for (final pm in _previewMatches) {
        // Resolve Teams
        String homeId = await _resolveTeamId(db, pm.homeTeam, myTeamId: myTeamId);
        String awayId = await _resolveTeamId(db, pm.awayTeam, myTeamId: myTeamId);

        // Check if match already exists by date+teams
        final existing = await (db.select(db.matches)
          ..where((m) => m.matchDate.equals(pm.date) & m.homeTeamId.equals(homeId) & m.awayTeamId.equals(awayId))
        ).getSingleOrNull();

        if (existing == null) {
          await db.matchDao.insertMatch(MatchesCompanion(
            id: drift.Value(const Uuid().v4()),
            homeTeamId: drift.Value(homeId),
            awayTeamId: drift.Value(awayId),
            matchDate: drift.Value(pm.date),
            status: drift.Value(pm.homeScore != null ? 'finished' : 'upcoming'),
            homeScore: drift.Value(pm.homeScore ?? 0),
            awayScore: drift.Value(pm.awayScore ?? 0),
            competition: drift.Value('Importiert'),
            venue: drift.Value(pm.location),
          ));
          importedCount++;
        }
      }

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('$importedCount Spiele importiert!')),
        );
        Navigator.pop(context);
      }
    } catch (e) {
       setState(() => _error = 'Fehler beim Speichern: $e');
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  Future<String> _resolveTeamId(AppDatabase db, String teamName, {String? myTeamId}) async {
    // If this teamName matches the detected _myTeamName AND we have a myTeamId set, use it.
    if (myTeamId != null && _myTeamName != null && teamName == _myTeamName) {
      return myTeamId;
    }

    // Try find by name
    final existing = await (db.select(db.teams)..where((t) => t.name.equals(teamName))).getSingleOrNull();
    if (existing != null) return existing.id;

    // Create new
    final newId = const Uuid().v4();
    await db.teamDao.insertTeam(TeamsCompanion(
      id: drift.Value(newId),
      name: drift.Value(teamName),
      createdAt: drift.Value(DateTime.now()),
      updatedAt: drift.Value(DateTime.now()),
    ));
    return newId;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Kalender Import')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                 Row(
                   children: [
                     Expanded(child: _buildModeButton('ICS Link', false)),
                     const SizedBox(width: 16),
                     Expanded(child: _buildModeButton('Handball4All (Empfohlen)', true)),
                   ],
                 ),
                 const SizedBox(height: 16),
                 if (_isH4AMode) ...[
                   Row(
                     children: [
                       Expanded(child: TextField(
                         controller: _clubIdController,
                         decoration: const InputDecoration(labelText: 'Club ID (cl)', hintText: '74986', border: OutlineInputBorder()),
                         keyboardType: TextInputType.number,
                       )),
                       const SizedBox(width: 8),
                       Expanded(child: TextField(
                         controller: _orgIdController,
                         decoration: const InputDecoration(labelText: 'Org ID (og)', hintText: '5', border: OutlineInputBorder()),
                         keyboardType: TextInputType.number,
                       )),
                     ],
                   ),
                   const SizedBox(height: 8),
                   TextField(
                     controller: _teamNameController,
                     decoration: const InputDecoration(labelText: 'Team Filter', hintText: 'Vohwinkeler STV II', border: OutlineInputBorder()),
                   ),
                 ] else ...[
                   TextField(
                     controller: _urlController,
                     decoration: const InputDecoration(
                       labelText: 'ICS Calendar URL',
                       hintText: 'webcal://...',
                       border: OutlineInputBorder(),
                     ),
                   ),
                 ],
                 const SizedBox(height: 16),
                 SizedBox(
                   width: double.infinity,
                   child: ElevatedButton(
                     onPressed: _isLoading ? null : _loadPreview,
                     child: _isLoading 
                        ? const SizedBox(height: 20, width: 20, child: CircularProgressIndicator(strokeWidth: 2)) 
                        : const Text('Vorschau laden'),
                   ),
                 ),
              ],
            ),
          ),
          const Divider(),
          if (_error != null)
            MaterialBanner(
              content: Text(_error!, style: const TextStyle(color: Colors.red)),
              actions: [
                TextButton(
                  onPressed: () => setState(() => _error = null),
                  child: const Text('OK'),
                )
              ],
              backgroundColor: Colors.red.withOpacity(0.1),
            ),
          
          if (_myTeamName != null)
             Padding(
               padding: const EdgeInsets.symmetric(horizontal: 16),
               child: Row(
                 children: [
                   const Text('Mein Team erkannt: '),
                   Chip(label: Text(_myTeamName!)),
                 ],
               ),
             ),

          Expanded(
            child: _isLoading && _previewMatches.isEmpty
                ? const Center(child: CircularProgressIndicator())
                : _buildGroupedList(),
          ),
          
          if (_previewMatches.isNotEmpty)
            SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: SizedBox(
                  width: double.infinity,
                  child: FilledButton.icon(
                    onPressed: _isLoading ? null : _import,
                    icon: const Icon(Icons.download),
                    label: Text('${_previewMatches.length} Spiele importieren'),
                    style: FilledButton.styleFrom(
                      padding: const EdgeInsets.all(16),
                      backgroundColor: const Color(0xFF10B981), // Emerald Green
                      foregroundColor: Colors.black,
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildGroupedList() {
    final now = DateTime.now();
    final todayStart = DateTime(now.year, now.month, now.day);
    final upcomingEnd = todayStart.add(const Duration(days: 14));

    final past = <ParsedMatch>[];
    final today = <ParsedMatch>[];
    final upcoming = <ParsedMatch>[];
    final future = <ParsedMatch>[];

    for (var m in _previewMatches) {
      if (m.date.isBefore(todayStart)) {
        past.add(m);
      } else if (m.date.year == todayStart.year && m.date.month == todayStart.month && m.date.day == todayStart.day) {
        today.add(m);
      } else if (m.date.isBefore(upcomingEnd)) {
        upcoming.add(m);
      } else {
        future.add(m);
      }
    }

    // Sort past desc (newest first), others asc
    past.sort((a, b) => b.date.compareTo(a.date));

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        if (today.isNotEmpty) ..._buildSection('Heute', today, Colors.green),
        if (upcoming.isNotEmpty) ..._buildSection('Demnächst (14 Tage)', upcoming, Colors.blue),
        if (future.isNotEmpty) ..._buildSection('Zukunft', future, Colors.white60),
        if (past.isNotEmpty) ..._buildSection('Vergangen', past, Colors.white38),
      ],
    );
  }

  List<Widget> _buildSection(String title, List<ParsedMatch> matches, Color color) {
    return [
      Padding(
        padding: const EdgeInsets.symmetric(vertical: 8.0),
        child: Text(
          title.toUpperCase(),
          style: TextStyle(
              color: color, fontSize: 12, fontWeight: FontWeight.bold, letterSpacing: 1.2),
        ),
      ),
      ...matches.map((m) {
         final f = DateFormat('dd.MM. HH:mm');
         String subtitle = '${f.format(m.date)} @ ${m.location}';
         
         // Add score info
         if (m.homeScore != null) {
           subtitle += '\nErgebnis: ${m.homeScore}:${m.awayScore}';
         } else if (m.date.isBefore(DateTime.now())) {
            // Check if we found a description but no score
            if (m.description != null && m.description!.isNotEmpty) {
                 subtitle += '\n(Kein Ergebnis im Kalender gefunden)';
            }
         }

         return Card(
           margin: const EdgeInsets.only(bottom: 8),
           child: ListTile(
             leading: Icon(Icons.circle, size: 12, color: color),
             title: Text('${m.homeTeam} vs ${m.awayTeam}', 
                style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
             subtitle: Text(subtitle, style: const TextStyle(fontSize: 12, height: 1.5)),
             isThreeLine: true,
             dense: true,
           ),
         );
      }),
      const SizedBox(height: 16),
    ];
  }
}

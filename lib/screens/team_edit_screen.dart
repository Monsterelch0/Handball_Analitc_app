import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:uuid/uuid.dart';
import 'package:drift/drift.dart' as drift;
import '../database/database.dart';
import '../providers/database_provider.dart';
import '../widgets/roster_import_dialog.dart';
import '../services/roster_import_service.dart';

/// Create or edit a team and its player roster.
class TeamEditScreen extends StatefulWidget {
  final String? teamId; // null = create new

  const TeamEditScreen({super.key, this.teamId});

  @override
  State<TeamEditScreen> createState() => _TeamEditScreenState();
}

class _TeamEditScreenState extends State<TeamEditScreen> {
  late final AppDatabase _db;
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _shortCtrl = TextEditingController();
  final _playerNameCtrl = TextEditingController();
  final _playerNumberCtrl = TextEditingController();
  String _playerPosition = 'KM';

  bool get _isEditing => widget.teamId != null;
  bool _loading = true;

  // In-memory player list (saved on form submit)
  List<_EditablePlayer> _players = [];

  static const _positions = ['TW', 'LA', 'RL', 'RM', 'RR', 'RA', 'KM'];

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _db = DatabaseProvider.of(context);
    if (_loading) {
      _loading = false;
      if (_isEditing) _loadTeam();
    }
  }

  Future<void> _loadTeam() async {
    final result = await _db.teamDao.getTeamWithPlayers(widget.teamId!);
    if (result == null) return;
    final (team, players) = result;
    setState(() {
      _nameCtrl.text = team.name;
      _shortCtrl.text = team.shortName ?? '';
      _players = players
          .map((p) => _EditablePlayer(
                id: p.id,
                jerseyNo: p.jerseyNo,
                lastName: p.lastName,
                firstName: p.firstName,
                position: p.position ?? 'KM',
              ))
          .toList();
    });
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _shortCtrl.dispose();
    _playerNameCtrl.dispose();
    _playerNumberCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_isEditing ? 'Team bearbeiten' : 'Neues Team'),
        actions: [
          TextButton.icon(
            onPressed: _onSave,
            icon: const Icon(Icons.check_rounded),
            label: const Text('Speichern'),
            style: TextButton.styleFrom(
              foregroundColor: const Color(0xFF10B981),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // ── Team Info ────────────────────────────
              _sectionHeader('TEAM INFO'),
              const SizedBox(height: 8),
              TextFormField(
                controller: _nameCtrl,
                decoration: const InputDecoration(
                  labelText: 'Teamname *',
                  hintText: 'z.B. TSV Musterstadt',
                  border: OutlineInputBorder(),
                ),
                validator: (v) =>
                    (v == null || v.trim().isEmpty) ? 'Name erforderlich' : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _shortCtrl,
                decoration: const InputDecoration(
                  labelText: 'Kürzel (optional)',
                  hintText: 'z.B. TSV',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 24),

              // ── Player Entry ────────────────────────
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _sectionHeader('KADER'),
                  TextButton.icon(
                    onPressed: _showImportDialog,
                    icon: const Icon(Icons.download_rounded, size: 16),
                    label: const Text('Import aus handball.net',
                        style: TextStyle(fontSize: 12)),
                    style: TextButton.styleFrom(
                      foregroundColor: const Color(0xFF00E5FF),
                      padding: EdgeInsets.zero,
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              _buildPlayerEntry(),
              const SizedBox(height: 16),

              // ── Player List ─────────────────────────
              if (_players.isNotEmpty) ...[
                Text('${_players.length} Spieler',
                    style: TextStyle(
                        fontSize: 12,
                        color: Colors.white.withValues(alpha: 0.4))),
                const SizedBox(height: 8),
                ..._players.map(_buildPlayerTile),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _sectionHeader(String text) {
    return Text(text,
        style: TextStyle(
          fontSize: 10,
          fontWeight: FontWeight.w700,
          letterSpacing: 1.5,
          color: Colors.white.withValues(alpha: 0.35),
        ));
  }

  Widget _buildPlayerEntry() {
    return Row(
      children: [
        // Jersey number
        SizedBox(
          width: 60,
          child: TextField(
            controller: _playerNumberCtrl,
            keyboardType: TextInputType.number,
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            decoration: const InputDecoration(
              labelText: '#',
              border: OutlineInputBorder(),
              contentPadding: EdgeInsets.symmetric(horizontal: 8, vertical: 12),
            ),
          ),
        ),
        const SizedBox(width: 8),
        // Name
        Expanded(
          child: TextField(
            controller: _playerNameCtrl,
            decoration: const InputDecoration(
              labelText: 'Name (optional)',
              border: OutlineInputBorder(),
              contentPadding: EdgeInsets.symmetric(horizontal: 8, vertical: 12),
            ),
          ),
        ),
        const SizedBox(width: 8),
        // Position
        DropdownButton<String>(
          value: _playerPosition,
          items: _positions
              .map((p) => DropdownMenuItem(value: p, child: Text(p)))
              .toList(),
          onChanged: (v) => setState(() => _playerPosition = v ?? 'KM'),
          underline: const SizedBox.shrink(),
        ),
        const SizedBox(width: 4),
        // Add
        IconButton.filled(
          onPressed: _addPlayer,
          icon: const Icon(Icons.add),
          style: IconButton.styleFrom(backgroundColor: const Color(0xFF6366F1)),
        ),
      ],
    );
  }

  Widget _buildPlayerTile(_EditablePlayer player) {
    return Container(
      margin: const EdgeInsets.only(bottom: 6),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        color: const Color(0xFF161B22),
        border: Border.all(color: Colors.white.withValues(alpha: 0.06)),
      ),
      child: ListTile(
        dense: true,
        leading: CircleAvatar(
          radius: 16,
          backgroundColor: const Color(0xFF6366F1).withValues(alpha: 0.2),
          child: Text('${player.jerseyNo ?? '-'}',
              style: const TextStyle(fontSize: 12, color: Color(0xFF6366F1))),
        ),
        title: Text(player.displayName,
            style: const TextStyle(fontSize: 13)),
        subtitle: Text(player.position,
            style: TextStyle(
                fontSize: 11,
                color: Colors.white.withValues(alpha: 0.4))),
        trailing: IconButton(
          icon: const Icon(Icons.close, size: 16),
          onPressed: () => setState(() => _players.remove(player)),
        ),
      ),
    );
  }

  void _addPlayer() {
    final numText = _playerNumberCtrl.text.trim();
    if (numText.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Trikotnummer eingeben')),
      );
      return;
    }

    final jerseyNo = int.tryParse(numText);

    // Check duplicate
    if (_players.any((p) => p.jerseyNo == jerseyNo)) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Nummer $jerseyNo existiert bereits')),
      );
      return;
    }

    final name = _playerNameCtrl.text.trim();
    setState(() {
      _players.add(_EditablePlayer(
        id: const Uuid().v4(),
        jerseyNo: jerseyNo,
        lastName: name.isEmpty ? '#$jerseyNo' : name,
        firstName: '',
        position: _playerPosition,
      ));
    });

    _playerNumberCtrl.clear();
    _playerNameCtrl.clear();
  }

  Future<void> _onSave() async {
    if (!_formKey.currentState!.validate()) return;

    final teamId = widget.teamId ?? const Uuid().v4();
    final now = DateTime.now();

    final teamEntry = TeamsCompanion(
      id: drift.Value(teamId),
      name: drift.Value(_nameCtrl.text.trim()),
      shortName: drift.Value(_shortCtrl.text.trim().isEmpty
          ? null
          : _shortCtrl.text.trim()),
      updatedAt: drift.Value(now),
    );

    if (_isEditing) {
      await _db.teamDao.updateTeam(teamEntry);
      // Delete old players and re-insert
      await _db.playerDao.deletePlayersByTeam(teamId);
    } else {
      await _db.teamDao.insertTeam(teamEntry);
    }

    // Insert all players
    final playerEntries = _players.map((p) => PlayersCompanion(
      id: drift.Value(p.id),
      teamId: drift.Value(teamId),
      firstName: drift.Value(p.firstName),
      lastName: drift.Value(p.lastName),
      jerseyNo: drift.Value(p.jerseyNo),
      position: drift.Value(p.position),
      createdAt: drift.Value(now),
      updatedAt: drift.Value(now),
    )).toList();

    if (playerEntries.isNotEmpty) {
      await _db.playerDao.insertPlayers(playerEntries);
    }

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('${_nameCtrl.text.trim()} gespeichert!')),
      );
      Navigator.of(context).pop();
    }
  }

  void _showImportDialog() {
    showDialog(
      context: context,
      builder: (ctx) => RosterImportDialog(
        onImport: (scrapedPlayers) {
          setState(() {
            for (final p in scrapedPlayers) {
              if (p.number != null &&
                  _players.any((iter) => iter.jerseyNo == p.number)) {
                continue;
              }
              // Basic split of "Nachname, Vorname" if present
              String last = p.name;
              String first = '';
              if (last.contains(',')) {
                final parts = last.split(',');
                last = parts[0].trim();
                if (parts.length > 1) first = parts[1].trim();
              } else if (last.contains(' ')) {
                // Heuristic: "Max Mustermann" -> Last: Mustermann, First: Max
                // But scraped format might vary. Let's keep it simple for now or try to split.
                // If "7 Max Mustermann", user pasted it.
                // RosterImportService returns full name.
                // Let's try to be smart.
                final parts = last.split(' ');
                if (parts.length > 1) {
                  last = parts.last;
                  first = parts.sublist(0, parts.length - 1).join(' ');
                }
              }

              _players.add(_EditablePlayer(
                id: const Uuid().v4(),
                jerseyNo: p.number,
                lastName: last,
                firstName: first,
                position: 'KM', 
              ));
            }
          });
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
                content: Text('${scrapedPlayers.length} Spieler importiert')),
          );
        },
      ),
    );
  }
}

/// Temporary in-memory player representation during editing.
class _EditablePlayer {
  final String id;
  final int? jerseyNo;
  final String lastName;
  final String firstName;
  final String position;

  _EditablePlayer({
    required this.id,
    required this.jerseyNo,
    required this.lastName,
    required this.firstName,
    required this.position,
  });

  String get displayName =>
      lastName.isNotEmpty ? lastName : '#${jerseyNo ?? '?'}';
}

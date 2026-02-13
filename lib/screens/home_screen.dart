import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../database/database.dart';
import '../providers/database_provider.dart';
import 'match_setup_screen.dart';
import 'team_list_screen.dart';
import 'match_history_screen.dart';
import 'calendar_import_screen.dart';

/// The home / dashboard screen of Antigravitey.
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late final AppDatabase _db;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _db = DatabaseProvider.of(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            _buildHeader(context),
            SliverPadding(
              padding: const EdgeInsets.all(16),
              sliver: SliverList(
                delegate: SliverChildListDelegate([
                  _buildQuickStartCard(context),
                  const SizedBox(height: 16),
                  _buildStatsOverview(context),
                  const SizedBox(height: 16),
                  _buildNavCards(context),
                  const SizedBox(height: 16),
                  _buildUpcomingMatches(context),
                  _buildRecentMatches(context),
                ]),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return SliverAppBar(
      expandedHeight: 120,
      floating: true,
      pinned: true,
      flexibleSpace: FlexibleSpaceBar(
        titlePadding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
        title: Row(
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                gradient: const LinearGradient(
                  colors: [Color(0xFF00E5FF), Color(0xFF6366F1)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: const Center(
                child: Text(
                  'A',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w900,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 10),
            const Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Antigravitey',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                    letterSpacing: -0.5,
                  ),
                ),
                Text(
                  'Handball Analytics',
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w400,
                    color: Color(0xFF00E5FF),
                    letterSpacing: 1,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
      actions: [
        IconButton(
          icon: const Icon(Icons.calendar_month_rounded, color: Colors.white),
          tooltip: 'Spielplan importieren',
          onPressed: () => Navigator.push(context,
              MaterialPageRoute(builder: (_) => const CalendarImportScreen())),
        ),
        PopupMenuButton<String>(
          icon: const Icon(Icons.more_vert, color: Colors.white),
          onSelected: (value) async {
            if (value == 'reset_db') {
              final confirm = await showDialog<bool>(
                context: context,
                builder: (ctx) => AlertDialog(
                  title: const Text('Datenbank löschen?'),
                  content: const Text(
                      'Alle Teams, Spieler und Spiele werden unwiderruflich gelöscht.'),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(ctx, false),
                      child: const Text('Abbrechen'),
                    ),
                    TextButton(
                      onPressed: () => Navigator.pop(ctx, true),
                      style: TextButton.styleFrom(foregroundColor: Colors.red),
                      child: const Text('Löschen'),
                    ),
                  ],
                ),
              );

              if (confirm == true) {
                await _db.deleteEverything();
                if (context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Datenbank wurde zurückgesetzt')),
                  );
                  setState(() {}); // Refresh UI
                }
              }
            }
          },
          itemBuilder: (context) => [
            const PopupMenuItem(
              value: 'reset_db',
              child: Row(
                children: [
                  Icon(Icons.delete_forever, color: Colors.red),
                  SizedBox(width: 8),
                  Text('Datenbank zurücksetzen', style: TextStyle(color: Colors.red)),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(width: 8),
      ],
    );
  }

  Widget _buildQuickStartCard(BuildContext context) {
    return GestureDetector(
      onTap: () => _onStartMatch(context),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          gradient: const LinearGradient(
            colors: [Color(0xFF00E5FF), Color(0xFF6366F1)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Neues Spiel',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w800,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Mannschaften & Spieler erfassen',
                    style: TextStyle(
                      fontSize: 13,
                      color: Colors.white.withValues(alpha: 0.8),
                    ),
                  ),
                ],
              ),
            ),
            Container(
              width: 56,
              height: 56,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withValues(alpha: 0.2),
              ),
              child: const Icon(
                Icons.add_rounded,
                size: 32,
                color: Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatsOverview(BuildContext context) {
    return FutureBuilder<List<int>>(
      future: Future.wait([
        _db.matchDao.countMatches(),
        _db.eventDao.countShotEvents(),
        _db.playerDao.getPlayersByTeam('').then((_) => 0), // placeholder
      ]),
      builder: (ctx, snap) {
        // Count all players across all teams
        return FutureBuilder<List<Team>>(
          future: _db.teamDao.getAllTeams(),
          builder: (ctx2, teamSnap) {
            final matchCount = snap.data?[0] ?? 0;
            final shotCount = snap.data?[1] ?? 0;

            return FutureBuilder<int>(
              future: _countAllPlayers(),
              builder: (ctx3, playerSnap) {
                final playerCount = playerSnap.data ?? 0;
                return Row(
                  children: [
                    _statCard('Spiele', '$matchCount',
                        Icons.sports_handball_rounded, const Color(0xFF6366F1)),
                    const SizedBox(width: 10),
                    _statCard('Würfe', '$shotCount',
                        Icons.track_changes_rounded, const Color(0xFF00E5FF)),
                    const SizedBox(width: 10),
                    _statCard('Spieler', '$playerCount',
                        Icons.people_rounded, const Color(0xFF10B981)),
                  ],
                );
              },
            );
          },
        );
      },
    );
  }

  Future<int> _countAllPlayers() async {
    final teams = await _db.teamDao.getAllTeams();
    int total = 0;
    for (final team in teams) {
      final players = await _db.playerDao.getPlayersByTeam(team.id);
      total += players.length;
    }
    return total;
  }

  Widget _statCard(String label, String value, IconData icon, Color color) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          color: const Color(0xFF161B22),
          border: Border.all(color: Colors.white.withValues(alpha: 0.06)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: color, size: 22),
            const SizedBox(height: 10),
            Text(
              value,
              style: const TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              label,
              style: TextStyle(
                fontSize: 12,
                color: Colors.white.withValues(alpha: 0.4),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNavCards(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _navCard(
            icon: Icons.groups_rounded,
            label: 'Mannschaften',
            color: const Color(0xFF6366F1),
            onTap: () => Navigator.push(context,
                MaterialPageRoute(builder: (_) => const TeamListScreen())),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: _navCard(
            icon: Icons.history_rounded,
            label: 'Spielverlauf',
            color: const Color(0xFF00E5FF),
            onTap: () => Navigator.push(context,
                MaterialPageRoute(builder: (_) => const MatchHistoryScreen())),
          ),
        ),
      ],
    );
  }

  Widget _navCard({
    required IconData icon,
    required String label,
    required Color color,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          color: const Color(0xFF161B22),
          border: Border.all(color: color.withValues(alpha: 0.2)),
        ),
        child: Row(
          children: [
            Icon(icon, color: color, size: 24),
            const SizedBox(width: 10),
            Text(label,
                style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: color)),
          ],
        ),
      ),
    );
  }

  Widget _buildUpcomingMatches(BuildContext context) {
    return FutureBuilder<List<Matche>>(
      future: _db.matchDao.getUpcomingMatches(limit: 3),
      builder: (context, snapshot) {
        final matches = snapshot.data ?? [];
        if (matches.isEmpty) return const SizedBox.shrink();

        return Column(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                gradient: const LinearGradient(
                  colors: [Color(0xFF161B22), Color(0xFF1F2937)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                border: Border.all(
                    color: const Color(0xFF10B981).withValues(alpha: 0.3)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        'NÄCHSTE SPIELE',
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 1.5,
                          color: const Color(0xFF10B981).withValues(alpha: 0.8),
                        ),
                      ),
                      const Spacer(),
                      const Icon(Icons.calendar_today_rounded,
                          size: 14, color: Color(0xFF10B981)),
                    ],
                  ),
                  const SizedBox(height: 12),
                  ...matches.map((m) => _buildUpcomingMatchTile(context, m)),
                ],
              ),
            ),
            const SizedBox(height: 16),
          ],
        );
      },
    );
  }

  Widget _buildUpcomingMatchTile(BuildContext context, Matche match) {
    final dateStr = DateFormat('dd.MM. HH:mm').format(match.matchDate);
    return InkWell(
      onTap: () {
        // Pre-fill setup screen
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => MatchSetupScreen(
              initialHomeTeamId: match.homeTeamId,
              initialAwayTeamId: match.awayTeamId,
            ),
          ),
        );
      },
      child: Padding(
        padding: const EdgeInsets.only(bottom: 8),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              decoration: BoxDecoration(
                color: const Color(0xFF10B981).withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(4),
              ),
              child: Text(dateStr,
                  style: const TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF10B981))),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Row(
                children: [
                  Expanded(
                    child: FutureBuilder<Team?>(
                      future: _db.teamDao.getTeamById(match.homeTeamId),
                      builder: (ctx, snap) => Text(
                          snap.data?.name ?? '?',
                          textAlign: TextAlign.right,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600)),
                    ),
                  ),
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 4),
                    child: Text('vs',
                        style: TextStyle(fontSize: 10, color: Colors.grey)),
                  ),
                  Expanded(
                    child: FutureBuilder<Team?>(
                      future: _db.teamDao.getTeamById(match.awayTeamId),
                      builder: (ctx, snap) => Text(
                          snap.data?.name ?? '?',
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600)),
                    ),
                  ),
                ],
              ),
            ),
            const Icon(Icons.play_circle_outline_rounded,
                size: 16, color: Colors.white54),
          ],
        ),
      ),
    );
  }

  Widget _buildRecentMatches(BuildContext context) {
    return FutureBuilder<List<Matche>>(
      future: _db.matchDao.getPastMatches(limit: 3),
      builder: (context, snapshot) {
        final matches = snapshot.data ?? [];

        return Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            color: const Color(0xFF161B22),
            border: Border.all(color: Colors.white.withValues(alpha: 0.06)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text(
                    'VERGANGENE SPIELE',
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 1.5,
                      color: Colors.white.withValues(alpha: 0.35),
                    ),
                  ),
                  const Spacer(),
                  if (matches.isNotEmpty)
                    GestureDetector(
                      onTap: () => Navigator.push(context,
                          MaterialPageRoute(builder: (_) => const MatchHistoryScreen())),
                      child: Text('Alle →',
                          style: TextStyle(
                              fontSize: 11,
                              color: const Color(0xFF00E5FF).withValues(alpha: 0.6))),
                    ),
                ],
              ),
              const SizedBox(height: 16),
              if (matches.isEmpty) _buildEmptyMatchPlaceholder(),
              ...matches.map(_buildRecentMatchTile),
            ],
          ),
        );
      },
    );
  }

  Widget _buildEmptyMatchPlaceholder() {
    return Center(
      child: Column(
        children: [
          Icon(
            Icons.sports_handball_rounded,
            size: 40,
            color: Colors.white.withValues(alpha: 0.1),
          ),
          const SizedBox(height: 8),
          Text(
            'Noch keine Spiele erfasst',
            style: TextStyle(
              fontSize: 13,
              color: Colors.white.withValues(alpha: 0.25),
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'Starte ein neues Spiel oben',
            style: TextStyle(
              fontSize: 12,
              color: Colors.white.withValues(alpha: 0.15),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRecentMatchTile(Matche match) {
    final dateStr = DateFormat('dd.MM.').format(match.matchDate);
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          Text(dateStr,
              style: TextStyle(
                  fontSize: 11,
                  color: Colors.white.withValues(alpha: 0.35))),
          const SizedBox(width: 12),
          Expanded(
            child: FutureBuilder<Team?>(
              future: _db.teamDao.getTeamById(match.homeTeamId),
              builder: (ctx, snap) =>
                  Text(snap.data?.name ?? '?', textAlign: TextAlign.right,
                      style: const TextStyle(fontSize: 12)),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Text(
              '${match.homeScore}:${match.awayScore}',
              style: const TextStyle(
                  fontSize: 14, fontWeight: FontWeight.w800),
            ),
          ),
          Expanded(
            child: FutureBuilder<Team?>(
              future: _db.teamDao.getTeamById(match.awayTeamId),
              builder: (ctx, snap) =>
                  Text(snap.data?.name ?? '?',
                      style: const TextStyle(fontSize: 12)),
            ),
          ),
        ],
      ),
    );
  }

  void _onStartMatch(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => const MatchSetupScreen(),
      ),
    );
  }
}

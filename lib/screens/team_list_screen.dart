import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';
import 'package:drift/drift.dart' as drift;
import '../database/database.dart';
import '../providers/database_provider.dart';
import '../providers/settings_provider.dart';
import 'team_edit_screen.dart';

/// Lists all saved teams with search, add, and delete.
class TeamListScreen extends ConsumerStatefulWidget {
  const TeamListScreen({super.key});

  @override
  ConsumerState<TeamListScreen> createState() => _TeamListScreenState();
}

class _TeamListScreenState extends ConsumerState<TeamListScreen> {
  late final AppDatabase _db;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _db = DatabaseProvider.of(context);
  }

  @override
  Widget build(BuildContext context) {
    final homeTeamIdAsync = ref.watch(homeTeamIdProvider);
    final homeTeamId = homeTeamIdAsync.valueOrNull;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Mannschaften'),
        actions: [
          IconButton(
            icon: const Icon(Icons.add_rounded),
            tooltip: 'Neues Team',
            onPressed: _onAddTeam,
          ),
        ],
      ),
      body: StreamBuilder<List<Team>>(
        stream: _db.teamDao.watchAllTeams(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          final teams = snapshot.data ?? [];

          if (teams.isEmpty) {
            return _buildEmptyState();
          }

          return ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: teams.length,
            separatorBuilder: (_, __) => const SizedBox(height: 8),
            itemBuilder: (context, index) =>
                _buildTeamCard(teams[index], homeTeamId),
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _onAddTeam,
        icon: const Icon(Icons.add_rounded),
        label: const Text('Neues Team'),
        backgroundColor: const Color(0xFF6366F1),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.groups_rounded,
              size: 64, color: Colors.white.withValues(alpha: 0.1)),
          const SizedBox(height: 16),
          Text('Noch keine Teams',
              style: TextStyle(
                  fontSize: 16, color: Colors.white.withValues(alpha: 0.3))),
          const SizedBox(height: 8),
          Text('Erstelle dein erstes Team',
              style: TextStyle(
                  fontSize: 13, color: Colors.white.withValues(alpha: 0.15))),
        ],
      ),
    );
  }

  Widget _buildTeamCard(Team team, String? homeTeamId) {
    final isHome = team.id == homeTeamId;
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: const Color(0xFF161B22),
        border: Border.all(
            color: isHome
                ? Colors.amber.withValues(alpha: 0.5)
                : Colors.white.withValues(alpha: 0.06),
            width: isHome ? 2 : 1),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
        leading: Container(
          width: 42,
          height: 42,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            gradient: const LinearGradient(
              colors: [Color(0xFF6366F1), Color(0xFF00E5FF)],
            ),
          ),
          child: Center(
            child: Text(
              (team.shortName ?? team.name).substring(0, 1).toUpperCase(),
              style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                  color: Colors.white),
            ),
          ),
        ),
        title: Text(team.name,
            style: const TextStyle(fontWeight: FontWeight.w600)),
        subtitle: FutureBuilder<List<Player>>(
          future: _db.playerDao.getPlayersByTeam(team.id),
          builder: (ctx, snap) {
            final count = snap.data?.length ?? 0;
            return Text('$count Spieler',
                style: TextStyle(
                    fontSize: 12, color: Colors.white.withValues(alpha: 0.4)));
          },
        ),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(
              icon: Icon(
                  isHome ? Icons.star_rounded : Icons.star_border_rounded),
              color: isHome ? Colors.amber : Colors.grey.withValues(alpha: 0.3),
              tooltip: isHome ? 'Mein Team' : 'Als mein Team markieren',
              onPressed: () {
                ref
                    .read(homeTeamIdProvider.notifier)
                    .setHomeTeamId(isHome ? null : team.id);
              },
            ),
            PopupMenuButton<String>(
              onSelected: (value) {
                if (value == 'edit') _onEditTeam(team);
                if (value == 'delete') _onDeleteTeam(team);
              },
              itemBuilder: (_) => [
                const PopupMenuItem(value: 'edit', child: Text('Bearbeiten')),
                const PopupMenuItem(
                  value: 'delete',
                  child: Text('Löschen', style: TextStyle(color: Colors.red)),
                ),
              ],
            ),
          ],
        ),
        onTap: () => _onEditTeam(team),
      ),
    );
  }

  void _onAddTeam() {
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => const TeamEditScreen()),
    );
  }

  void _onEditTeam(Team team) {
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => TeamEditScreen(teamId: team.id)),
    );
  }

  void _onDeleteTeam(Team team) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Team löschen?'),
        content: Text('Soll "${team.name}" wirklich gelöscht werden?\n'
            'Alle Spieler des Teams werden ebenfalls entfernt.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Abbrechen'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Löschen', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );

    if (confirm == true) {
      await _db.playerDao.deletePlayersByTeam(team.id);
      await _db.teamDao.deleteTeam(team.id);
    }
  }
}

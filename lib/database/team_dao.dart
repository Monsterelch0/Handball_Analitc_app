import 'package:drift/drift.dart';
import 'database.dart';

part 'team_dao.g.dart';

@DriftAccessor(tables: [Teams, Players])
class TeamDao extends DatabaseAccessor<AppDatabase> with _$TeamDaoMixin {
  TeamDao(super.db);

  // ── Streams ────────────────────────────────────────────

  Stream<List<Team>> watchAllTeams() =>
      (select(teams)..orderBy([(t) => OrderingTerm.asc(t.name)])).watch();

  // ── Reads ──────────────────────────────────────────────

  Future<List<Team>> getAllTeams() =>
      (select(teams)..orderBy([(t) => OrderingTerm.asc(t.name)])).get();

  Future<Team?> getTeamById(String id) =>
      (select(teams)..where((t) => t.id.equals(id))).getSingleOrNull();

  /// Returns a team and all its players.
  Future<(Team, List<Player>)?> getTeamWithPlayers(String teamId) async {
    final team = await getTeamById(teamId);
    if (team == null) return null;
    final roster = await (select(players)
          ..where((p) => p.teamId.equals(teamId))
          ..orderBy([(p) => OrderingTerm.asc(p.jerseyNo)]))
        .get();
    return (team, roster);
  }

  // ── Writes ─────────────────────────────────────────────

  Future<void> insertTeam(TeamsCompanion entry) =>
      into(teams).insert(entry);

  Future<void> updateTeam(TeamsCompanion entry) =>
      (update(teams)..where((t) => t.id.equals(entry.id.value)))
          .write(entry);

  Future<void> deleteTeam(String id) =>
      (delete(teams)..where((t) => t.id.equals(id))).go();
}

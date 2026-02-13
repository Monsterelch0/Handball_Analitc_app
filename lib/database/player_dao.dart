import 'package:drift/drift.dart';
import 'database.dart';

part 'player_dao.g.dart';

@DriftAccessor(tables: [Players])
class PlayerDao extends DatabaseAccessor<AppDatabase> with _$PlayerDaoMixin {
  PlayerDao(super.db);

  // ── Streams ────────────────────────────────────────────

  Stream<List<Player>> watchPlayersByTeam(String teamId) =>
      (select(players)
            ..where((p) => p.teamId.equals(teamId))
            ..orderBy([(p) => OrderingTerm.asc(p.jerseyNo)]))
          .watch();

  // ── Reads ──────────────────────────────────────────────

  Future<List<Player>> getPlayersByTeam(String teamId) =>
      (select(players)
            ..where((p) => p.teamId.equals(teamId))
            ..orderBy([(p) => OrderingTerm.asc(p.jerseyNo)]))
          .get();

  Future<Player?> getPlayerById(String id) =>
      (select(players)..where((p) => p.id.equals(id))).getSingleOrNull();

  // ── Writes ─────────────────────────────────────────────

  Future<void> insertPlayer(PlayersCompanion entry) =>
      into(players).insert(entry);

  Future<void> insertPlayers(List<PlayersCompanion> entries) async {
    await batch((b) => b.insertAll(players, entries));
  }

  Future<void> updatePlayer(PlayersCompanion entry) =>
      (update(players)..where((p) => p.id.equals(entry.id.value)))
          .write(entry);

  Future<void> deletePlayer(String id) =>
      (delete(players)..where((p) => p.id.equals(id))).go();

  Future<void> deletePlayersByTeam(String teamId) =>
      (delete(players)..where((p) => p.teamId.equals(teamId))).go();
}

import 'package:drift/drift.dart';
import 'database.dart';

part 'match_dao.g.dart';

@DriftAccessor(tables: [Matches, Events, Teams])
class MatchDao extends DatabaseAccessor<AppDatabase> with _$MatchDaoMixin {
  MatchDao(super.db);

  // ── Streams ────────────────────────────────────────────

  Stream<List<Matche>> watchAllMatches() =>
      (select(matches)..orderBy([(m) => OrderingTerm.desc(m.matchDate)]))
          .watch();

  // ── Reads ──────────────────────────────────────────────

  Future<List<Matche>> getAllMatches() =>
      (select(matches)..orderBy([(m) => OrderingTerm.desc(m.matchDate)])).get();

  Future<List<Matche>> getRecentMatches({int limit = 5}) =>
      (select(matches)
            ..orderBy([(m) => OrderingTerm.desc(m.matchDate)])
            ..limit(limit))
          .get();

  Future<List<Matche>> getUpcomingMatches({int limit = 3}) =>
      (select(matches)
            ..where((m) => m.matchDate.isBiggerThanValue(DateTime.now()))
            ..orderBy([(m) => OrderingTerm.asc(m.matchDate)])
            ..limit(limit))
          .get();

  Future<List<Matche>> getPastMatches({int limit = 3}) =>
      (select(matches)
            ..where((m) => m.matchDate.isSmallerThanValue(DateTime.now()))
            ..orderBy([(m) => OrderingTerm.desc(m.matchDate)])
            ..limit(limit))
          .get();

  Future<Matche?> getMatchById(String id) =>
      (select(matches)..where((m) => m.id.equals(id))).getSingleOrNull();

  Future<int> countMatches() async {
    final count = countAll();
    final query = selectOnly(matches)..addColumns([count]);
    final result = await query.getSingle();
    return result.read(count) ?? 0;
  }

  // ── Writes ─────────────────────────────────────────────

  Future<void> insertMatch(MatchesCompanion entry) =>
      into(matches).insert(entry);

  Future<void> updateMatch(MatchesCompanion entry) =>
      (update(matches)..where((m) => m.id.equals(entry.id.value)))
          .write(entry);

  Future<void> deleteMatch(String id) =>
      (delete(matches)..where((m) => m.id.equals(id))).go();
}

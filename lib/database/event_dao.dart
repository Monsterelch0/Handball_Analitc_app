import 'package:drift/drift.dart';
import 'database.dart';

part 'event_dao.g.dart';

@DriftAccessor(tables: [Events])
class EventDao extends DatabaseAccessor<AppDatabase> with _$EventDaoMixin {
  EventDao(super.db);

  // ── Reads ──────────────────────────────────────────────

  Future<List<Event>> getEventsByMatch(String matchId) =>
      (select(events)
            ..where((e) => e.matchId.equals(matchId))
            ..orderBy([(e) => OrderingTerm.asc(e.gameTimeSec)]))
          .get();

  Future<int> countAllEvents() async {
    final count = countAll();
    final query = selectOnly(events)..addColumns([count]);
    final result = await query.getSingle();
    return result.read(count) ?? 0;
  }

  Future<int> countShotEvents() async {
    final count = countAll();
    final query = selectOnly(events)
      ..addColumns([count])
      ..where(events.eventType.equals('shot'));
    final result = await query.getSingle();
    return result.read(count) ?? 0;
  }

  // ── Writes ─────────────────────────────────────────────

  Future<void> insertEvent(EventsCompanion entry) =>
      into(events).insert(entry);

  Future<void> insertEvents(List<EventsCompanion> entries) async {
    await batch((b) => b.insertAll(events, entries));
  }

  Future<void> deleteEventsByMatch(String matchId) =>
      (delete(events)..where((e) => e.matchId.equals(matchId))).go();
}

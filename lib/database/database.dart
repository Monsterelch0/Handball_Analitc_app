import 'dart:io';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;

import 'team_dao.dart';
import 'player_dao.dart';
import 'match_dao.dart';
import 'event_dao.dart';

part 'database.g.dart';

// ── Tables ───────────────────────────────────────────────

class Teams extends Table {
  TextColumn get id => text()();
  TextColumn get name => text().withLength(min: 1, max: 100)();
  TextColumn get shortName => text().nullable()();
  TextColumn get nuligaId => text().nullable()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();

  @override
  Set<Column> get primaryKey => {id};
}

class Players extends Table {
  TextColumn get id => text()();
  TextColumn get teamId => text().references(Teams, #id)();
  TextColumn get firstName => text().withDefault(const Constant(''))();
  TextColumn get lastName => text().withLength(min: 1, max: 100)();
  IntColumn get jerseyNo => integer().nullable()();
  TextColumn get position => text().nullable()(); // GK, LW, LB, CB, RB, RW, PV
  TextColumn get hand => text().nullable()();     // L, R, BOTH
  TextColumn get nuligaId => text().nullable()();
  TextColumn get photoUrl => text().nullable()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();

  @override
  Set<Column> get primaryKey => {id};
}

class Matches extends Table {
  TextColumn get id => text()();
  TextColumn get homeTeamId => text().references(Teams, #id)();
  TextColumn get awayTeamId => text().references(Teams, #id)();
  DateTimeColumn get matchDate => dateTime()();
  IntColumn get homeScore => integer().withDefault(const Constant(0))();
  IntColumn get awayScore => integer().withDefault(const Constant(0))();
  IntColumn get half => integer().withDefault(const Constant(1))();
  TextColumn get status => text().withDefault(const Constant('upcoming'))(); // upcoming, live, finished
  TextColumn get venue => text().nullable()();
  TextColumn get competition => text().nullable()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();

  @override
  Set<Column> get primaryKey => {id};
}

class Events extends Table {
  TextColumn get id => text()();
  TextColumn get matchId => text().references(Matches, #id)();
  TextColumn get teamId => text()();
  TextColumn get eventType => text()(); // shot, turnover, suspension
  TextColumn get playerId => text().nullable()();
  TextColumn get goalkeeperId => text().nullable()();
  RealColumn get originX => real().nullable()();
  RealColumn get originY => real().nullable()();
  IntColumn get targetCol => integer().nullable()();
  IntColumn get targetRow => integer().nullable()();
  TextColumn get result => text().nullable()();    // goal, save, miss, post, block
  TextColumn get shotType => text().nullable()();   // standing, jump, spin, etc.
  TextColumn get subType => text().nullable()();    // turnover/suspension type
  IntColumn get gameTimeSec => integer().withDefault(const Constant(0))();
  IntColumn get half => integer().withDefault(const Constant(1))();
  BoolColumn get isFastBreak => boolean().withDefault(const Constant(false))();
  IntColumn get durationSec => integer().nullable()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();

  @override
  Set<Column> get primaryKey => {id};
}

// ── Database ─────────────────────────────────────────────

@DriftDatabase(
  tables: [Teams, Players, Matches, Events],
  daos: [TeamDao, PlayerDao, MatchDao, EventDao],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  @override
  int get schemaVersion => 1;

  // Convenient DAO accessors
  TeamDao get teamDao => TeamDao(this);
  PlayerDao get playerDao => PlayerDao(this);
  MatchDao get matchDao => MatchDao(this);
  EventDao get eventDao => EventDao(this);

  Future<void> deleteEverything() {
    return transaction(() async {
      await delete(events).go();
      await delete(matches).go();
      await delete(players).go();
      await delete(teams).go();
    });
  }
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dbFolder = await getApplicationDocumentsDirectory();
    final file = File(p.join(dbFolder.path, 'antigravitey.sqlite'));
    return NativeDatabase.createInBackground(file);
  });
}

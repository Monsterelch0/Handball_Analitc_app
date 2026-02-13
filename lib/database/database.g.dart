// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'database.dart';

// ignore_for_file: type=lint
class $TeamsTable extends Teams with TableInfo<$TeamsTable, Team> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TeamsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
      'name', aliasedName, false,
      additionalChecks:
          GeneratedColumn.checkTextLength(minTextLength: 1, maxTextLength: 100),
      type: DriftSqlType.string,
      requiredDuringInsert: true);
  static const VerificationMeta _shortNameMeta =
      const VerificationMeta('shortName');
  @override
  late final GeneratedColumn<String> shortName = GeneratedColumn<String>(
      'short_name', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _nuligaIdMeta =
      const VerificationMeta('nuligaId');
  @override
  late final GeneratedColumn<String> nuligaId = GeneratedColumn<String>(
      'nuliga_id', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: currentDateAndTime);
  static const VerificationMeta _updatedAtMeta =
      const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
      'updated_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: currentDateAndTime);
  @override
  List<GeneratedColumn> get $columns =>
      [id, name, shortName, nuligaId, createdAt, updatedAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'teams';
  @override
  VerificationContext validateIntegrity(Insertable<Team> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
          _nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('short_name')) {
      context.handle(_shortNameMeta,
          shortName.isAcceptableOrUnknown(data['short_name']!, _shortNameMeta));
    }
    if (data.containsKey('nuliga_id')) {
      context.handle(_nuligaIdMeta,
          nuligaId.isAcceptableOrUnknown(data['nuliga_id']!, _nuligaIdMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta,
          updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Team map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Team(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      name: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}name'])!,
      shortName: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}short_name']),
      nuligaId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}nuliga_id']),
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
      updatedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}updated_at'])!,
    );
  }

  @override
  $TeamsTable createAlias(String alias) {
    return $TeamsTable(attachedDatabase, alias);
  }
}

class Team extends DataClass implements Insertable<Team> {
  final String id;
  final String name;
  final String? shortName;
  final String? nuligaId;
  final DateTime createdAt;
  final DateTime updatedAt;
  const Team(
      {required this.id,
      required this.name,
      this.shortName,
      this.nuligaId,
      required this.createdAt,
      required this.updatedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || shortName != null) {
      map['short_name'] = Variable<String>(shortName);
    }
    if (!nullToAbsent || nuligaId != null) {
      map['nuliga_id'] = Variable<String>(nuligaId);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  TeamsCompanion toCompanion(bool nullToAbsent) {
    return TeamsCompanion(
      id: Value(id),
      name: Value(name),
      shortName: shortName == null && nullToAbsent
          ? const Value.absent()
          : Value(shortName),
      nuligaId: nuligaId == null && nullToAbsent
          ? const Value.absent()
          : Value(nuligaId),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory Team.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Team(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      shortName: serializer.fromJson<String?>(json['shortName']),
      nuligaId: serializer.fromJson<String?>(json['nuligaId']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'shortName': serializer.toJson<String?>(shortName),
      'nuligaId': serializer.toJson<String?>(nuligaId),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  Team copyWith(
          {String? id,
          String? name,
          Value<String?> shortName = const Value.absent(),
          Value<String?> nuligaId = const Value.absent(),
          DateTime? createdAt,
          DateTime? updatedAt}) =>
      Team(
        id: id ?? this.id,
        name: name ?? this.name,
        shortName: shortName.present ? shortName.value : this.shortName,
        nuligaId: nuligaId.present ? nuligaId.value : this.nuligaId,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
      );
  Team copyWithCompanion(TeamsCompanion data) {
    return Team(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      shortName: data.shortName.present ? data.shortName.value : this.shortName,
      nuligaId: data.nuligaId.present ? data.nuligaId.value : this.nuligaId,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Team(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('shortName: $shortName, ')
          ..write('nuligaId: $nuligaId, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, name, shortName, nuligaId, createdAt, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Team &&
          other.id == this.id &&
          other.name == this.name &&
          other.shortName == this.shortName &&
          other.nuligaId == this.nuligaId &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class TeamsCompanion extends UpdateCompanion<Team> {
  final Value<String> id;
  final Value<String> name;
  final Value<String?> shortName;
  final Value<String?> nuligaId;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const TeamsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.shortName = const Value.absent(),
    this.nuligaId = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  TeamsCompanion.insert({
    required String id,
    required String name,
    this.shortName = const Value.absent(),
    this.nuligaId = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        name = Value(name);
  static Insertable<Team> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<String>? shortName,
    Expression<String>? nuligaId,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (shortName != null) 'short_name': shortName,
      if (nuligaId != null) 'nuliga_id': nuligaId,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  TeamsCompanion copyWith(
      {Value<String>? id,
      Value<String>? name,
      Value<String?>? shortName,
      Value<String?>? nuligaId,
      Value<DateTime>? createdAt,
      Value<DateTime>? updatedAt,
      Value<int>? rowid}) {
    return TeamsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      shortName: shortName ?? this.shortName,
      nuligaId: nuligaId ?? this.nuligaId,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (shortName.present) {
      map['short_name'] = Variable<String>(shortName.value);
    }
    if (nuligaId.present) {
      map['nuliga_id'] = Variable<String>(nuligaId.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TeamsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('shortName: $shortName, ')
          ..write('nuligaId: $nuligaId, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PlayersTable extends Players with TableInfo<$PlayersTable, Player> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PlayersTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _teamIdMeta = const VerificationMeta('teamId');
  @override
  late final GeneratedColumn<String> teamId = GeneratedColumn<String>(
      'team_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES teams (id)'));
  static const VerificationMeta _firstNameMeta =
      const VerificationMeta('firstName');
  @override
  late final GeneratedColumn<String> firstName = GeneratedColumn<String>(
      'first_name', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant(''));
  static const VerificationMeta _lastNameMeta =
      const VerificationMeta('lastName');
  @override
  late final GeneratedColumn<String> lastName = GeneratedColumn<String>(
      'last_name', aliasedName, false,
      additionalChecks:
          GeneratedColumn.checkTextLength(minTextLength: 1, maxTextLength: 100),
      type: DriftSqlType.string,
      requiredDuringInsert: true);
  static const VerificationMeta _jerseyNoMeta =
      const VerificationMeta('jerseyNo');
  @override
  late final GeneratedColumn<int> jerseyNo = GeneratedColumn<int>(
      'jersey_no', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _positionMeta =
      const VerificationMeta('position');
  @override
  late final GeneratedColumn<String> position = GeneratedColumn<String>(
      'position', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _handMeta = const VerificationMeta('hand');
  @override
  late final GeneratedColumn<String> hand = GeneratedColumn<String>(
      'hand', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _nuligaIdMeta =
      const VerificationMeta('nuligaId');
  @override
  late final GeneratedColumn<String> nuligaId = GeneratedColumn<String>(
      'nuliga_id', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _photoUrlMeta =
      const VerificationMeta('photoUrl');
  @override
  late final GeneratedColumn<String> photoUrl = GeneratedColumn<String>(
      'photo_url', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: currentDateAndTime);
  static const VerificationMeta _updatedAtMeta =
      const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
      'updated_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: currentDateAndTime);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        teamId,
        firstName,
        lastName,
        jerseyNo,
        position,
        hand,
        nuligaId,
        photoUrl,
        createdAt,
        updatedAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'players';
  @override
  VerificationContext validateIntegrity(Insertable<Player> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('team_id')) {
      context.handle(_teamIdMeta,
          teamId.isAcceptableOrUnknown(data['team_id']!, _teamIdMeta));
    } else if (isInserting) {
      context.missing(_teamIdMeta);
    }
    if (data.containsKey('first_name')) {
      context.handle(_firstNameMeta,
          firstName.isAcceptableOrUnknown(data['first_name']!, _firstNameMeta));
    }
    if (data.containsKey('last_name')) {
      context.handle(_lastNameMeta,
          lastName.isAcceptableOrUnknown(data['last_name']!, _lastNameMeta));
    } else if (isInserting) {
      context.missing(_lastNameMeta);
    }
    if (data.containsKey('jersey_no')) {
      context.handle(_jerseyNoMeta,
          jerseyNo.isAcceptableOrUnknown(data['jersey_no']!, _jerseyNoMeta));
    }
    if (data.containsKey('position')) {
      context.handle(_positionMeta,
          position.isAcceptableOrUnknown(data['position']!, _positionMeta));
    }
    if (data.containsKey('hand')) {
      context.handle(
          _handMeta, hand.isAcceptableOrUnknown(data['hand']!, _handMeta));
    }
    if (data.containsKey('nuliga_id')) {
      context.handle(_nuligaIdMeta,
          nuligaId.isAcceptableOrUnknown(data['nuliga_id']!, _nuligaIdMeta));
    }
    if (data.containsKey('photo_url')) {
      context.handle(_photoUrlMeta,
          photoUrl.isAcceptableOrUnknown(data['photo_url']!, _photoUrlMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta,
          updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Player map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Player(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      teamId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}team_id'])!,
      firstName: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}first_name'])!,
      lastName: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}last_name'])!,
      jerseyNo: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}jersey_no']),
      position: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}position']),
      hand: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}hand']),
      nuligaId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}nuliga_id']),
      photoUrl: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}photo_url']),
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
      updatedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}updated_at'])!,
    );
  }

  @override
  $PlayersTable createAlias(String alias) {
    return $PlayersTable(attachedDatabase, alias);
  }
}

class Player extends DataClass implements Insertable<Player> {
  final String id;
  final String teamId;
  final String firstName;
  final String lastName;
  final int? jerseyNo;
  final String? position;
  final String? hand;
  final String? nuligaId;
  final String? photoUrl;
  final DateTime createdAt;
  final DateTime updatedAt;
  const Player(
      {required this.id,
      required this.teamId,
      required this.firstName,
      required this.lastName,
      this.jerseyNo,
      this.position,
      this.hand,
      this.nuligaId,
      this.photoUrl,
      required this.createdAt,
      required this.updatedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['team_id'] = Variable<String>(teamId);
    map['first_name'] = Variable<String>(firstName);
    map['last_name'] = Variable<String>(lastName);
    if (!nullToAbsent || jerseyNo != null) {
      map['jersey_no'] = Variable<int>(jerseyNo);
    }
    if (!nullToAbsent || position != null) {
      map['position'] = Variable<String>(position);
    }
    if (!nullToAbsent || hand != null) {
      map['hand'] = Variable<String>(hand);
    }
    if (!nullToAbsent || nuligaId != null) {
      map['nuliga_id'] = Variable<String>(nuligaId);
    }
    if (!nullToAbsent || photoUrl != null) {
      map['photo_url'] = Variable<String>(photoUrl);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  PlayersCompanion toCompanion(bool nullToAbsent) {
    return PlayersCompanion(
      id: Value(id),
      teamId: Value(teamId),
      firstName: Value(firstName),
      lastName: Value(lastName),
      jerseyNo: jerseyNo == null && nullToAbsent
          ? const Value.absent()
          : Value(jerseyNo),
      position: position == null && nullToAbsent
          ? const Value.absent()
          : Value(position),
      hand: hand == null && nullToAbsent ? const Value.absent() : Value(hand),
      nuligaId: nuligaId == null && nullToAbsent
          ? const Value.absent()
          : Value(nuligaId),
      photoUrl: photoUrl == null && nullToAbsent
          ? const Value.absent()
          : Value(photoUrl),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory Player.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Player(
      id: serializer.fromJson<String>(json['id']),
      teamId: serializer.fromJson<String>(json['teamId']),
      firstName: serializer.fromJson<String>(json['firstName']),
      lastName: serializer.fromJson<String>(json['lastName']),
      jerseyNo: serializer.fromJson<int?>(json['jerseyNo']),
      position: serializer.fromJson<String?>(json['position']),
      hand: serializer.fromJson<String?>(json['hand']),
      nuligaId: serializer.fromJson<String?>(json['nuligaId']),
      photoUrl: serializer.fromJson<String?>(json['photoUrl']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'teamId': serializer.toJson<String>(teamId),
      'firstName': serializer.toJson<String>(firstName),
      'lastName': serializer.toJson<String>(lastName),
      'jerseyNo': serializer.toJson<int?>(jerseyNo),
      'position': serializer.toJson<String?>(position),
      'hand': serializer.toJson<String?>(hand),
      'nuligaId': serializer.toJson<String?>(nuligaId),
      'photoUrl': serializer.toJson<String?>(photoUrl),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  Player copyWith(
          {String? id,
          String? teamId,
          String? firstName,
          String? lastName,
          Value<int?> jerseyNo = const Value.absent(),
          Value<String?> position = const Value.absent(),
          Value<String?> hand = const Value.absent(),
          Value<String?> nuligaId = const Value.absent(),
          Value<String?> photoUrl = const Value.absent(),
          DateTime? createdAt,
          DateTime? updatedAt}) =>
      Player(
        id: id ?? this.id,
        teamId: teamId ?? this.teamId,
        firstName: firstName ?? this.firstName,
        lastName: lastName ?? this.lastName,
        jerseyNo: jerseyNo.present ? jerseyNo.value : this.jerseyNo,
        position: position.present ? position.value : this.position,
        hand: hand.present ? hand.value : this.hand,
        nuligaId: nuligaId.present ? nuligaId.value : this.nuligaId,
        photoUrl: photoUrl.present ? photoUrl.value : this.photoUrl,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
      );
  Player copyWithCompanion(PlayersCompanion data) {
    return Player(
      id: data.id.present ? data.id.value : this.id,
      teamId: data.teamId.present ? data.teamId.value : this.teamId,
      firstName: data.firstName.present ? data.firstName.value : this.firstName,
      lastName: data.lastName.present ? data.lastName.value : this.lastName,
      jerseyNo: data.jerseyNo.present ? data.jerseyNo.value : this.jerseyNo,
      position: data.position.present ? data.position.value : this.position,
      hand: data.hand.present ? data.hand.value : this.hand,
      nuligaId: data.nuligaId.present ? data.nuligaId.value : this.nuligaId,
      photoUrl: data.photoUrl.present ? data.photoUrl.value : this.photoUrl,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Player(')
          ..write('id: $id, ')
          ..write('teamId: $teamId, ')
          ..write('firstName: $firstName, ')
          ..write('lastName: $lastName, ')
          ..write('jerseyNo: $jerseyNo, ')
          ..write('position: $position, ')
          ..write('hand: $hand, ')
          ..write('nuligaId: $nuligaId, ')
          ..write('photoUrl: $photoUrl, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, teamId, firstName, lastName, jerseyNo,
      position, hand, nuligaId, photoUrl, createdAt, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Player &&
          other.id == this.id &&
          other.teamId == this.teamId &&
          other.firstName == this.firstName &&
          other.lastName == this.lastName &&
          other.jerseyNo == this.jerseyNo &&
          other.position == this.position &&
          other.hand == this.hand &&
          other.nuligaId == this.nuligaId &&
          other.photoUrl == this.photoUrl &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class PlayersCompanion extends UpdateCompanion<Player> {
  final Value<String> id;
  final Value<String> teamId;
  final Value<String> firstName;
  final Value<String> lastName;
  final Value<int?> jerseyNo;
  final Value<String?> position;
  final Value<String?> hand;
  final Value<String?> nuligaId;
  final Value<String?> photoUrl;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const PlayersCompanion({
    this.id = const Value.absent(),
    this.teamId = const Value.absent(),
    this.firstName = const Value.absent(),
    this.lastName = const Value.absent(),
    this.jerseyNo = const Value.absent(),
    this.position = const Value.absent(),
    this.hand = const Value.absent(),
    this.nuligaId = const Value.absent(),
    this.photoUrl = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PlayersCompanion.insert({
    required String id,
    required String teamId,
    this.firstName = const Value.absent(),
    required String lastName,
    this.jerseyNo = const Value.absent(),
    this.position = const Value.absent(),
    this.hand = const Value.absent(),
    this.nuligaId = const Value.absent(),
    this.photoUrl = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        teamId = Value(teamId),
        lastName = Value(lastName);
  static Insertable<Player> custom({
    Expression<String>? id,
    Expression<String>? teamId,
    Expression<String>? firstName,
    Expression<String>? lastName,
    Expression<int>? jerseyNo,
    Expression<String>? position,
    Expression<String>? hand,
    Expression<String>? nuligaId,
    Expression<String>? photoUrl,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (teamId != null) 'team_id': teamId,
      if (firstName != null) 'first_name': firstName,
      if (lastName != null) 'last_name': lastName,
      if (jerseyNo != null) 'jersey_no': jerseyNo,
      if (position != null) 'position': position,
      if (hand != null) 'hand': hand,
      if (nuligaId != null) 'nuliga_id': nuligaId,
      if (photoUrl != null) 'photo_url': photoUrl,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PlayersCompanion copyWith(
      {Value<String>? id,
      Value<String>? teamId,
      Value<String>? firstName,
      Value<String>? lastName,
      Value<int?>? jerseyNo,
      Value<String?>? position,
      Value<String?>? hand,
      Value<String?>? nuligaId,
      Value<String?>? photoUrl,
      Value<DateTime>? createdAt,
      Value<DateTime>? updatedAt,
      Value<int>? rowid}) {
    return PlayersCompanion(
      id: id ?? this.id,
      teamId: teamId ?? this.teamId,
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,
      jerseyNo: jerseyNo ?? this.jerseyNo,
      position: position ?? this.position,
      hand: hand ?? this.hand,
      nuligaId: nuligaId ?? this.nuligaId,
      photoUrl: photoUrl ?? this.photoUrl,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (teamId.present) {
      map['team_id'] = Variable<String>(teamId.value);
    }
    if (firstName.present) {
      map['first_name'] = Variable<String>(firstName.value);
    }
    if (lastName.present) {
      map['last_name'] = Variable<String>(lastName.value);
    }
    if (jerseyNo.present) {
      map['jersey_no'] = Variable<int>(jerseyNo.value);
    }
    if (position.present) {
      map['position'] = Variable<String>(position.value);
    }
    if (hand.present) {
      map['hand'] = Variable<String>(hand.value);
    }
    if (nuligaId.present) {
      map['nuliga_id'] = Variable<String>(nuligaId.value);
    }
    if (photoUrl.present) {
      map['photo_url'] = Variable<String>(photoUrl.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PlayersCompanion(')
          ..write('id: $id, ')
          ..write('teamId: $teamId, ')
          ..write('firstName: $firstName, ')
          ..write('lastName: $lastName, ')
          ..write('jerseyNo: $jerseyNo, ')
          ..write('position: $position, ')
          ..write('hand: $hand, ')
          ..write('nuligaId: $nuligaId, ')
          ..write('photoUrl: $photoUrl, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $MatchesTable extends Matches with TableInfo<$MatchesTable, Matche> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MatchesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _homeTeamIdMeta =
      const VerificationMeta('homeTeamId');
  @override
  late final GeneratedColumn<String> homeTeamId = GeneratedColumn<String>(
      'home_team_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES teams (id)'));
  static const VerificationMeta _awayTeamIdMeta =
      const VerificationMeta('awayTeamId');
  @override
  late final GeneratedColumn<String> awayTeamId = GeneratedColumn<String>(
      'away_team_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES teams (id)'));
  static const VerificationMeta _matchDateMeta =
      const VerificationMeta('matchDate');
  @override
  late final GeneratedColumn<DateTime> matchDate = GeneratedColumn<DateTime>(
      'match_date', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _homeScoreMeta =
      const VerificationMeta('homeScore');
  @override
  late final GeneratedColumn<int> homeScore = GeneratedColumn<int>(
      'home_score', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _awayScoreMeta =
      const VerificationMeta('awayScore');
  @override
  late final GeneratedColumn<int> awayScore = GeneratedColumn<int>(
      'away_score', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _halfMeta = const VerificationMeta('half');
  @override
  late final GeneratedColumn<int> half = GeneratedColumn<int>(
      'half', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(1));
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
      'status', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('upcoming'));
  static const VerificationMeta _venueMeta = const VerificationMeta('venue');
  @override
  late final GeneratedColumn<String> venue = GeneratedColumn<String>(
      'venue', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _competitionMeta =
      const VerificationMeta('competition');
  @override
  late final GeneratedColumn<String> competition = GeneratedColumn<String>(
      'competition', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: currentDateAndTime);
  static const VerificationMeta _updatedAtMeta =
      const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
      'updated_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: currentDateAndTime);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        homeTeamId,
        awayTeamId,
        matchDate,
        homeScore,
        awayScore,
        half,
        status,
        venue,
        competition,
        createdAt,
        updatedAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'matches';
  @override
  VerificationContext validateIntegrity(Insertable<Matche> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('home_team_id')) {
      context.handle(
          _homeTeamIdMeta,
          homeTeamId.isAcceptableOrUnknown(
              data['home_team_id']!, _homeTeamIdMeta));
    } else if (isInserting) {
      context.missing(_homeTeamIdMeta);
    }
    if (data.containsKey('away_team_id')) {
      context.handle(
          _awayTeamIdMeta,
          awayTeamId.isAcceptableOrUnknown(
              data['away_team_id']!, _awayTeamIdMeta));
    } else if (isInserting) {
      context.missing(_awayTeamIdMeta);
    }
    if (data.containsKey('match_date')) {
      context.handle(_matchDateMeta,
          matchDate.isAcceptableOrUnknown(data['match_date']!, _matchDateMeta));
    } else if (isInserting) {
      context.missing(_matchDateMeta);
    }
    if (data.containsKey('home_score')) {
      context.handle(_homeScoreMeta,
          homeScore.isAcceptableOrUnknown(data['home_score']!, _homeScoreMeta));
    }
    if (data.containsKey('away_score')) {
      context.handle(_awayScoreMeta,
          awayScore.isAcceptableOrUnknown(data['away_score']!, _awayScoreMeta));
    }
    if (data.containsKey('half')) {
      context.handle(
          _halfMeta, half.isAcceptableOrUnknown(data['half']!, _halfMeta));
    }
    if (data.containsKey('status')) {
      context.handle(_statusMeta,
          status.isAcceptableOrUnknown(data['status']!, _statusMeta));
    }
    if (data.containsKey('venue')) {
      context.handle(
          _venueMeta, venue.isAcceptableOrUnknown(data['venue']!, _venueMeta));
    }
    if (data.containsKey('competition')) {
      context.handle(
          _competitionMeta,
          competition.isAcceptableOrUnknown(
              data['competition']!, _competitionMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta,
          updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Matche map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Matche(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      homeTeamId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}home_team_id'])!,
      awayTeamId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}away_team_id'])!,
      matchDate: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}match_date'])!,
      homeScore: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}home_score'])!,
      awayScore: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}away_score'])!,
      half: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}half'])!,
      status: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}status'])!,
      venue: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}venue']),
      competition: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}competition']),
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
      updatedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}updated_at'])!,
    );
  }

  @override
  $MatchesTable createAlias(String alias) {
    return $MatchesTable(attachedDatabase, alias);
  }
}

class Matche extends DataClass implements Insertable<Matche> {
  final String id;
  final String homeTeamId;
  final String awayTeamId;
  final DateTime matchDate;
  final int homeScore;
  final int awayScore;
  final int half;
  final String status;
  final String? venue;
  final String? competition;
  final DateTime createdAt;
  final DateTime updatedAt;
  const Matche(
      {required this.id,
      required this.homeTeamId,
      required this.awayTeamId,
      required this.matchDate,
      required this.homeScore,
      required this.awayScore,
      required this.half,
      required this.status,
      this.venue,
      this.competition,
      required this.createdAt,
      required this.updatedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['home_team_id'] = Variable<String>(homeTeamId);
    map['away_team_id'] = Variable<String>(awayTeamId);
    map['match_date'] = Variable<DateTime>(matchDate);
    map['home_score'] = Variable<int>(homeScore);
    map['away_score'] = Variable<int>(awayScore);
    map['half'] = Variable<int>(half);
    map['status'] = Variable<String>(status);
    if (!nullToAbsent || venue != null) {
      map['venue'] = Variable<String>(venue);
    }
    if (!nullToAbsent || competition != null) {
      map['competition'] = Variable<String>(competition);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  MatchesCompanion toCompanion(bool nullToAbsent) {
    return MatchesCompanion(
      id: Value(id),
      homeTeamId: Value(homeTeamId),
      awayTeamId: Value(awayTeamId),
      matchDate: Value(matchDate),
      homeScore: Value(homeScore),
      awayScore: Value(awayScore),
      half: Value(half),
      status: Value(status),
      venue:
          venue == null && nullToAbsent ? const Value.absent() : Value(venue),
      competition: competition == null && nullToAbsent
          ? const Value.absent()
          : Value(competition),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory Matche.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Matche(
      id: serializer.fromJson<String>(json['id']),
      homeTeamId: serializer.fromJson<String>(json['homeTeamId']),
      awayTeamId: serializer.fromJson<String>(json['awayTeamId']),
      matchDate: serializer.fromJson<DateTime>(json['matchDate']),
      homeScore: serializer.fromJson<int>(json['homeScore']),
      awayScore: serializer.fromJson<int>(json['awayScore']),
      half: serializer.fromJson<int>(json['half']),
      status: serializer.fromJson<String>(json['status']),
      venue: serializer.fromJson<String?>(json['venue']),
      competition: serializer.fromJson<String?>(json['competition']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'homeTeamId': serializer.toJson<String>(homeTeamId),
      'awayTeamId': serializer.toJson<String>(awayTeamId),
      'matchDate': serializer.toJson<DateTime>(matchDate),
      'homeScore': serializer.toJson<int>(homeScore),
      'awayScore': serializer.toJson<int>(awayScore),
      'half': serializer.toJson<int>(half),
      'status': serializer.toJson<String>(status),
      'venue': serializer.toJson<String?>(venue),
      'competition': serializer.toJson<String?>(competition),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  Matche copyWith(
          {String? id,
          String? homeTeamId,
          String? awayTeamId,
          DateTime? matchDate,
          int? homeScore,
          int? awayScore,
          int? half,
          String? status,
          Value<String?> venue = const Value.absent(),
          Value<String?> competition = const Value.absent(),
          DateTime? createdAt,
          DateTime? updatedAt}) =>
      Matche(
        id: id ?? this.id,
        homeTeamId: homeTeamId ?? this.homeTeamId,
        awayTeamId: awayTeamId ?? this.awayTeamId,
        matchDate: matchDate ?? this.matchDate,
        homeScore: homeScore ?? this.homeScore,
        awayScore: awayScore ?? this.awayScore,
        half: half ?? this.half,
        status: status ?? this.status,
        venue: venue.present ? venue.value : this.venue,
        competition: competition.present ? competition.value : this.competition,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
      );
  Matche copyWithCompanion(MatchesCompanion data) {
    return Matche(
      id: data.id.present ? data.id.value : this.id,
      homeTeamId:
          data.homeTeamId.present ? data.homeTeamId.value : this.homeTeamId,
      awayTeamId:
          data.awayTeamId.present ? data.awayTeamId.value : this.awayTeamId,
      matchDate: data.matchDate.present ? data.matchDate.value : this.matchDate,
      homeScore: data.homeScore.present ? data.homeScore.value : this.homeScore,
      awayScore: data.awayScore.present ? data.awayScore.value : this.awayScore,
      half: data.half.present ? data.half.value : this.half,
      status: data.status.present ? data.status.value : this.status,
      venue: data.venue.present ? data.venue.value : this.venue,
      competition:
          data.competition.present ? data.competition.value : this.competition,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Matche(')
          ..write('id: $id, ')
          ..write('homeTeamId: $homeTeamId, ')
          ..write('awayTeamId: $awayTeamId, ')
          ..write('matchDate: $matchDate, ')
          ..write('homeScore: $homeScore, ')
          ..write('awayScore: $awayScore, ')
          ..write('half: $half, ')
          ..write('status: $status, ')
          ..write('venue: $venue, ')
          ..write('competition: $competition, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id,
      homeTeamId,
      awayTeamId,
      matchDate,
      homeScore,
      awayScore,
      half,
      status,
      venue,
      competition,
      createdAt,
      updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Matche &&
          other.id == this.id &&
          other.homeTeamId == this.homeTeamId &&
          other.awayTeamId == this.awayTeamId &&
          other.matchDate == this.matchDate &&
          other.homeScore == this.homeScore &&
          other.awayScore == this.awayScore &&
          other.half == this.half &&
          other.status == this.status &&
          other.venue == this.venue &&
          other.competition == this.competition &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class MatchesCompanion extends UpdateCompanion<Matche> {
  final Value<String> id;
  final Value<String> homeTeamId;
  final Value<String> awayTeamId;
  final Value<DateTime> matchDate;
  final Value<int> homeScore;
  final Value<int> awayScore;
  final Value<int> half;
  final Value<String> status;
  final Value<String?> venue;
  final Value<String?> competition;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const MatchesCompanion({
    this.id = const Value.absent(),
    this.homeTeamId = const Value.absent(),
    this.awayTeamId = const Value.absent(),
    this.matchDate = const Value.absent(),
    this.homeScore = const Value.absent(),
    this.awayScore = const Value.absent(),
    this.half = const Value.absent(),
    this.status = const Value.absent(),
    this.venue = const Value.absent(),
    this.competition = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  MatchesCompanion.insert({
    required String id,
    required String homeTeamId,
    required String awayTeamId,
    required DateTime matchDate,
    this.homeScore = const Value.absent(),
    this.awayScore = const Value.absent(),
    this.half = const Value.absent(),
    this.status = const Value.absent(),
    this.venue = const Value.absent(),
    this.competition = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        homeTeamId = Value(homeTeamId),
        awayTeamId = Value(awayTeamId),
        matchDate = Value(matchDate);
  static Insertable<Matche> custom({
    Expression<String>? id,
    Expression<String>? homeTeamId,
    Expression<String>? awayTeamId,
    Expression<DateTime>? matchDate,
    Expression<int>? homeScore,
    Expression<int>? awayScore,
    Expression<int>? half,
    Expression<String>? status,
    Expression<String>? venue,
    Expression<String>? competition,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (homeTeamId != null) 'home_team_id': homeTeamId,
      if (awayTeamId != null) 'away_team_id': awayTeamId,
      if (matchDate != null) 'match_date': matchDate,
      if (homeScore != null) 'home_score': homeScore,
      if (awayScore != null) 'away_score': awayScore,
      if (half != null) 'half': half,
      if (status != null) 'status': status,
      if (venue != null) 'venue': venue,
      if (competition != null) 'competition': competition,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  MatchesCompanion copyWith(
      {Value<String>? id,
      Value<String>? homeTeamId,
      Value<String>? awayTeamId,
      Value<DateTime>? matchDate,
      Value<int>? homeScore,
      Value<int>? awayScore,
      Value<int>? half,
      Value<String>? status,
      Value<String?>? venue,
      Value<String?>? competition,
      Value<DateTime>? createdAt,
      Value<DateTime>? updatedAt,
      Value<int>? rowid}) {
    return MatchesCompanion(
      id: id ?? this.id,
      homeTeamId: homeTeamId ?? this.homeTeamId,
      awayTeamId: awayTeamId ?? this.awayTeamId,
      matchDate: matchDate ?? this.matchDate,
      homeScore: homeScore ?? this.homeScore,
      awayScore: awayScore ?? this.awayScore,
      half: half ?? this.half,
      status: status ?? this.status,
      venue: venue ?? this.venue,
      competition: competition ?? this.competition,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (homeTeamId.present) {
      map['home_team_id'] = Variable<String>(homeTeamId.value);
    }
    if (awayTeamId.present) {
      map['away_team_id'] = Variable<String>(awayTeamId.value);
    }
    if (matchDate.present) {
      map['match_date'] = Variable<DateTime>(matchDate.value);
    }
    if (homeScore.present) {
      map['home_score'] = Variable<int>(homeScore.value);
    }
    if (awayScore.present) {
      map['away_score'] = Variable<int>(awayScore.value);
    }
    if (half.present) {
      map['half'] = Variable<int>(half.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (venue.present) {
      map['venue'] = Variable<String>(venue.value);
    }
    if (competition.present) {
      map['competition'] = Variable<String>(competition.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MatchesCompanion(')
          ..write('id: $id, ')
          ..write('homeTeamId: $homeTeamId, ')
          ..write('awayTeamId: $awayTeamId, ')
          ..write('matchDate: $matchDate, ')
          ..write('homeScore: $homeScore, ')
          ..write('awayScore: $awayScore, ')
          ..write('half: $half, ')
          ..write('status: $status, ')
          ..write('venue: $venue, ')
          ..write('competition: $competition, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $EventsTable extends Events with TableInfo<$EventsTable, Event> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $EventsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _matchIdMeta =
      const VerificationMeta('matchId');
  @override
  late final GeneratedColumn<String> matchId = GeneratedColumn<String>(
      'match_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES matches (id)'));
  static const VerificationMeta _teamIdMeta = const VerificationMeta('teamId');
  @override
  late final GeneratedColumn<String> teamId = GeneratedColumn<String>(
      'team_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _eventTypeMeta =
      const VerificationMeta('eventType');
  @override
  late final GeneratedColumn<String> eventType = GeneratedColumn<String>(
      'event_type', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _playerIdMeta =
      const VerificationMeta('playerId');
  @override
  late final GeneratedColumn<String> playerId = GeneratedColumn<String>(
      'player_id', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _goalkeeperIdMeta =
      const VerificationMeta('goalkeeperId');
  @override
  late final GeneratedColumn<String> goalkeeperId = GeneratedColumn<String>(
      'goalkeeper_id', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _originXMeta =
      const VerificationMeta('originX');
  @override
  late final GeneratedColumn<double> originX = GeneratedColumn<double>(
      'origin_x', aliasedName, true,
      type: DriftSqlType.double, requiredDuringInsert: false);
  static const VerificationMeta _originYMeta =
      const VerificationMeta('originY');
  @override
  late final GeneratedColumn<double> originY = GeneratedColumn<double>(
      'origin_y', aliasedName, true,
      type: DriftSqlType.double, requiredDuringInsert: false);
  static const VerificationMeta _targetColMeta =
      const VerificationMeta('targetCol');
  @override
  late final GeneratedColumn<int> targetCol = GeneratedColumn<int>(
      'target_col', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _targetRowMeta =
      const VerificationMeta('targetRow');
  @override
  late final GeneratedColumn<int> targetRow = GeneratedColumn<int>(
      'target_row', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _resultMeta = const VerificationMeta('result');
  @override
  late final GeneratedColumn<String> result = GeneratedColumn<String>(
      'result', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _shotTypeMeta =
      const VerificationMeta('shotType');
  @override
  late final GeneratedColumn<String> shotType = GeneratedColumn<String>(
      'shot_type', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _subTypeMeta =
      const VerificationMeta('subType');
  @override
  late final GeneratedColumn<String> subType = GeneratedColumn<String>(
      'sub_type', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _gameTimeSecMeta =
      const VerificationMeta('gameTimeSec');
  @override
  late final GeneratedColumn<int> gameTimeSec = GeneratedColumn<int>(
      'game_time_sec', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _halfMeta = const VerificationMeta('half');
  @override
  late final GeneratedColumn<int> half = GeneratedColumn<int>(
      'half', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(1));
  static const VerificationMeta _isFastBreakMeta =
      const VerificationMeta('isFastBreak');
  @override
  late final GeneratedColumn<bool> isFastBreak = GeneratedColumn<bool>(
      'is_fast_break', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("is_fast_break" IN (0, 1))'),
      defaultValue: const Constant(false));
  static const VerificationMeta _durationSecMeta =
      const VerificationMeta('durationSec');
  @override
  late final GeneratedColumn<int> durationSec = GeneratedColumn<int>(
      'duration_sec', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: currentDateAndTime);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        matchId,
        teamId,
        eventType,
        playerId,
        goalkeeperId,
        originX,
        originY,
        targetCol,
        targetRow,
        result,
        shotType,
        subType,
        gameTimeSec,
        half,
        isFastBreak,
        durationSec,
        createdAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'events';
  @override
  VerificationContext validateIntegrity(Insertable<Event> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('match_id')) {
      context.handle(_matchIdMeta,
          matchId.isAcceptableOrUnknown(data['match_id']!, _matchIdMeta));
    } else if (isInserting) {
      context.missing(_matchIdMeta);
    }
    if (data.containsKey('team_id')) {
      context.handle(_teamIdMeta,
          teamId.isAcceptableOrUnknown(data['team_id']!, _teamIdMeta));
    } else if (isInserting) {
      context.missing(_teamIdMeta);
    }
    if (data.containsKey('event_type')) {
      context.handle(_eventTypeMeta,
          eventType.isAcceptableOrUnknown(data['event_type']!, _eventTypeMeta));
    } else if (isInserting) {
      context.missing(_eventTypeMeta);
    }
    if (data.containsKey('player_id')) {
      context.handle(_playerIdMeta,
          playerId.isAcceptableOrUnknown(data['player_id']!, _playerIdMeta));
    }
    if (data.containsKey('goalkeeper_id')) {
      context.handle(
          _goalkeeperIdMeta,
          goalkeeperId.isAcceptableOrUnknown(
              data['goalkeeper_id']!, _goalkeeperIdMeta));
    }
    if (data.containsKey('origin_x')) {
      context.handle(_originXMeta,
          originX.isAcceptableOrUnknown(data['origin_x']!, _originXMeta));
    }
    if (data.containsKey('origin_y')) {
      context.handle(_originYMeta,
          originY.isAcceptableOrUnknown(data['origin_y']!, _originYMeta));
    }
    if (data.containsKey('target_col')) {
      context.handle(_targetColMeta,
          targetCol.isAcceptableOrUnknown(data['target_col']!, _targetColMeta));
    }
    if (data.containsKey('target_row')) {
      context.handle(_targetRowMeta,
          targetRow.isAcceptableOrUnknown(data['target_row']!, _targetRowMeta));
    }
    if (data.containsKey('result')) {
      context.handle(_resultMeta,
          result.isAcceptableOrUnknown(data['result']!, _resultMeta));
    }
    if (data.containsKey('shot_type')) {
      context.handle(_shotTypeMeta,
          shotType.isAcceptableOrUnknown(data['shot_type']!, _shotTypeMeta));
    }
    if (data.containsKey('sub_type')) {
      context.handle(_subTypeMeta,
          subType.isAcceptableOrUnknown(data['sub_type']!, _subTypeMeta));
    }
    if (data.containsKey('game_time_sec')) {
      context.handle(
          _gameTimeSecMeta,
          gameTimeSec.isAcceptableOrUnknown(
              data['game_time_sec']!, _gameTimeSecMeta));
    }
    if (data.containsKey('half')) {
      context.handle(
          _halfMeta, half.isAcceptableOrUnknown(data['half']!, _halfMeta));
    }
    if (data.containsKey('is_fast_break')) {
      context.handle(
          _isFastBreakMeta,
          isFastBreak.isAcceptableOrUnknown(
              data['is_fast_break']!, _isFastBreakMeta));
    }
    if (data.containsKey('duration_sec')) {
      context.handle(
          _durationSecMeta,
          durationSec.isAcceptableOrUnknown(
              data['duration_sec']!, _durationSecMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Event map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Event(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      matchId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}match_id'])!,
      teamId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}team_id'])!,
      eventType: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}event_type'])!,
      playerId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}player_id']),
      goalkeeperId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}goalkeeper_id']),
      originX: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}origin_x']),
      originY: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}origin_y']),
      targetCol: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}target_col']),
      targetRow: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}target_row']),
      result: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}result']),
      shotType: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}shot_type']),
      subType: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}sub_type']),
      gameTimeSec: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}game_time_sec'])!,
      half: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}half'])!,
      isFastBreak: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_fast_break'])!,
      durationSec: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}duration_sec']),
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
    );
  }

  @override
  $EventsTable createAlias(String alias) {
    return $EventsTable(attachedDatabase, alias);
  }
}

class Event extends DataClass implements Insertable<Event> {
  final String id;
  final String matchId;
  final String teamId;
  final String eventType;
  final String? playerId;
  final String? goalkeeperId;
  final double? originX;
  final double? originY;
  final int? targetCol;
  final int? targetRow;
  final String? result;
  final String? shotType;
  final String? subType;
  final int gameTimeSec;
  final int half;
  final bool isFastBreak;
  final int? durationSec;
  final DateTime createdAt;
  const Event(
      {required this.id,
      required this.matchId,
      required this.teamId,
      required this.eventType,
      this.playerId,
      this.goalkeeperId,
      this.originX,
      this.originY,
      this.targetCol,
      this.targetRow,
      this.result,
      this.shotType,
      this.subType,
      required this.gameTimeSec,
      required this.half,
      required this.isFastBreak,
      this.durationSec,
      required this.createdAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['match_id'] = Variable<String>(matchId);
    map['team_id'] = Variable<String>(teamId);
    map['event_type'] = Variable<String>(eventType);
    if (!nullToAbsent || playerId != null) {
      map['player_id'] = Variable<String>(playerId);
    }
    if (!nullToAbsent || goalkeeperId != null) {
      map['goalkeeper_id'] = Variable<String>(goalkeeperId);
    }
    if (!nullToAbsent || originX != null) {
      map['origin_x'] = Variable<double>(originX);
    }
    if (!nullToAbsent || originY != null) {
      map['origin_y'] = Variable<double>(originY);
    }
    if (!nullToAbsent || targetCol != null) {
      map['target_col'] = Variable<int>(targetCol);
    }
    if (!nullToAbsent || targetRow != null) {
      map['target_row'] = Variable<int>(targetRow);
    }
    if (!nullToAbsent || result != null) {
      map['result'] = Variable<String>(result);
    }
    if (!nullToAbsent || shotType != null) {
      map['shot_type'] = Variable<String>(shotType);
    }
    if (!nullToAbsent || subType != null) {
      map['sub_type'] = Variable<String>(subType);
    }
    map['game_time_sec'] = Variable<int>(gameTimeSec);
    map['half'] = Variable<int>(half);
    map['is_fast_break'] = Variable<bool>(isFastBreak);
    if (!nullToAbsent || durationSec != null) {
      map['duration_sec'] = Variable<int>(durationSec);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  EventsCompanion toCompanion(bool nullToAbsent) {
    return EventsCompanion(
      id: Value(id),
      matchId: Value(matchId),
      teamId: Value(teamId),
      eventType: Value(eventType),
      playerId: playerId == null && nullToAbsent
          ? const Value.absent()
          : Value(playerId),
      goalkeeperId: goalkeeperId == null && nullToAbsent
          ? const Value.absent()
          : Value(goalkeeperId),
      originX: originX == null && nullToAbsent
          ? const Value.absent()
          : Value(originX),
      originY: originY == null && nullToAbsent
          ? const Value.absent()
          : Value(originY),
      targetCol: targetCol == null && nullToAbsent
          ? const Value.absent()
          : Value(targetCol),
      targetRow: targetRow == null && nullToAbsent
          ? const Value.absent()
          : Value(targetRow),
      result:
          result == null && nullToAbsent ? const Value.absent() : Value(result),
      shotType: shotType == null && nullToAbsent
          ? const Value.absent()
          : Value(shotType),
      subType: subType == null && nullToAbsent
          ? const Value.absent()
          : Value(subType),
      gameTimeSec: Value(gameTimeSec),
      half: Value(half),
      isFastBreak: Value(isFastBreak),
      durationSec: durationSec == null && nullToAbsent
          ? const Value.absent()
          : Value(durationSec),
      createdAt: Value(createdAt),
    );
  }

  factory Event.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Event(
      id: serializer.fromJson<String>(json['id']),
      matchId: serializer.fromJson<String>(json['matchId']),
      teamId: serializer.fromJson<String>(json['teamId']),
      eventType: serializer.fromJson<String>(json['eventType']),
      playerId: serializer.fromJson<String?>(json['playerId']),
      goalkeeperId: serializer.fromJson<String?>(json['goalkeeperId']),
      originX: serializer.fromJson<double?>(json['originX']),
      originY: serializer.fromJson<double?>(json['originY']),
      targetCol: serializer.fromJson<int?>(json['targetCol']),
      targetRow: serializer.fromJson<int?>(json['targetRow']),
      result: serializer.fromJson<String?>(json['result']),
      shotType: serializer.fromJson<String?>(json['shotType']),
      subType: serializer.fromJson<String?>(json['subType']),
      gameTimeSec: serializer.fromJson<int>(json['gameTimeSec']),
      half: serializer.fromJson<int>(json['half']),
      isFastBreak: serializer.fromJson<bool>(json['isFastBreak']),
      durationSec: serializer.fromJson<int?>(json['durationSec']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'matchId': serializer.toJson<String>(matchId),
      'teamId': serializer.toJson<String>(teamId),
      'eventType': serializer.toJson<String>(eventType),
      'playerId': serializer.toJson<String?>(playerId),
      'goalkeeperId': serializer.toJson<String?>(goalkeeperId),
      'originX': serializer.toJson<double?>(originX),
      'originY': serializer.toJson<double?>(originY),
      'targetCol': serializer.toJson<int?>(targetCol),
      'targetRow': serializer.toJson<int?>(targetRow),
      'result': serializer.toJson<String?>(result),
      'shotType': serializer.toJson<String?>(shotType),
      'subType': serializer.toJson<String?>(subType),
      'gameTimeSec': serializer.toJson<int>(gameTimeSec),
      'half': serializer.toJson<int>(half),
      'isFastBreak': serializer.toJson<bool>(isFastBreak),
      'durationSec': serializer.toJson<int?>(durationSec),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  Event copyWith(
          {String? id,
          String? matchId,
          String? teamId,
          String? eventType,
          Value<String?> playerId = const Value.absent(),
          Value<String?> goalkeeperId = const Value.absent(),
          Value<double?> originX = const Value.absent(),
          Value<double?> originY = const Value.absent(),
          Value<int?> targetCol = const Value.absent(),
          Value<int?> targetRow = const Value.absent(),
          Value<String?> result = const Value.absent(),
          Value<String?> shotType = const Value.absent(),
          Value<String?> subType = const Value.absent(),
          int? gameTimeSec,
          int? half,
          bool? isFastBreak,
          Value<int?> durationSec = const Value.absent(),
          DateTime? createdAt}) =>
      Event(
        id: id ?? this.id,
        matchId: matchId ?? this.matchId,
        teamId: teamId ?? this.teamId,
        eventType: eventType ?? this.eventType,
        playerId: playerId.present ? playerId.value : this.playerId,
        goalkeeperId:
            goalkeeperId.present ? goalkeeperId.value : this.goalkeeperId,
        originX: originX.present ? originX.value : this.originX,
        originY: originY.present ? originY.value : this.originY,
        targetCol: targetCol.present ? targetCol.value : this.targetCol,
        targetRow: targetRow.present ? targetRow.value : this.targetRow,
        result: result.present ? result.value : this.result,
        shotType: shotType.present ? shotType.value : this.shotType,
        subType: subType.present ? subType.value : this.subType,
        gameTimeSec: gameTimeSec ?? this.gameTimeSec,
        half: half ?? this.half,
        isFastBreak: isFastBreak ?? this.isFastBreak,
        durationSec: durationSec.present ? durationSec.value : this.durationSec,
        createdAt: createdAt ?? this.createdAt,
      );
  Event copyWithCompanion(EventsCompanion data) {
    return Event(
      id: data.id.present ? data.id.value : this.id,
      matchId: data.matchId.present ? data.matchId.value : this.matchId,
      teamId: data.teamId.present ? data.teamId.value : this.teamId,
      eventType: data.eventType.present ? data.eventType.value : this.eventType,
      playerId: data.playerId.present ? data.playerId.value : this.playerId,
      goalkeeperId: data.goalkeeperId.present
          ? data.goalkeeperId.value
          : this.goalkeeperId,
      originX: data.originX.present ? data.originX.value : this.originX,
      originY: data.originY.present ? data.originY.value : this.originY,
      targetCol: data.targetCol.present ? data.targetCol.value : this.targetCol,
      targetRow: data.targetRow.present ? data.targetRow.value : this.targetRow,
      result: data.result.present ? data.result.value : this.result,
      shotType: data.shotType.present ? data.shotType.value : this.shotType,
      subType: data.subType.present ? data.subType.value : this.subType,
      gameTimeSec:
          data.gameTimeSec.present ? data.gameTimeSec.value : this.gameTimeSec,
      half: data.half.present ? data.half.value : this.half,
      isFastBreak:
          data.isFastBreak.present ? data.isFastBreak.value : this.isFastBreak,
      durationSec:
          data.durationSec.present ? data.durationSec.value : this.durationSec,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Event(')
          ..write('id: $id, ')
          ..write('matchId: $matchId, ')
          ..write('teamId: $teamId, ')
          ..write('eventType: $eventType, ')
          ..write('playerId: $playerId, ')
          ..write('goalkeeperId: $goalkeeperId, ')
          ..write('originX: $originX, ')
          ..write('originY: $originY, ')
          ..write('targetCol: $targetCol, ')
          ..write('targetRow: $targetRow, ')
          ..write('result: $result, ')
          ..write('shotType: $shotType, ')
          ..write('subType: $subType, ')
          ..write('gameTimeSec: $gameTimeSec, ')
          ..write('half: $half, ')
          ..write('isFastBreak: $isFastBreak, ')
          ..write('durationSec: $durationSec, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id,
      matchId,
      teamId,
      eventType,
      playerId,
      goalkeeperId,
      originX,
      originY,
      targetCol,
      targetRow,
      result,
      shotType,
      subType,
      gameTimeSec,
      half,
      isFastBreak,
      durationSec,
      createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Event &&
          other.id == this.id &&
          other.matchId == this.matchId &&
          other.teamId == this.teamId &&
          other.eventType == this.eventType &&
          other.playerId == this.playerId &&
          other.goalkeeperId == this.goalkeeperId &&
          other.originX == this.originX &&
          other.originY == this.originY &&
          other.targetCol == this.targetCol &&
          other.targetRow == this.targetRow &&
          other.result == this.result &&
          other.shotType == this.shotType &&
          other.subType == this.subType &&
          other.gameTimeSec == this.gameTimeSec &&
          other.half == this.half &&
          other.isFastBreak == this.isFastBreak &&
          other.durationSec == this.durationSec &&
          other.createdAt == this.createdAt);
}

class EventsCompanion extends UpdateCompanion<Event> {
  final Value<String> id;
  final Value<String> matchId;
  final Value<String> teamId;
  final Value<String> eventType;
  final Value<String?> playerId;
  final Value<String?> goalkeeperId;
  final Value<double?> originX;
  final Value<double?> originY;
  final Value<int?> targetCol;
  final Value<int?> targetRow;
  final Value<String?> result;
  final Value<String?> shotType;
  final Value<String?> subType;
  final Value<int> gameTimeSec;
  final Value<int> half;
  final Value<bool> isFastBreak;
  final Value<int?> durationSec;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const EventsCompanion({
    this.id = const Value.absent(),
    this.matchId = const Value.absent(),
    this.teamId = const Value.absent(),
    this.eventType = const Value.absent(),
    this.playerId = const Value.absent(),
    this.goalkeeperId = const Value.absent(),
    this.originX = const Value.absent(),
    this.originY = const Value.absent(),
    this.targetCol = const Value.absent(),
    this.targetRow = const Value.absent(),
    this.result = const Value.absent(),
    this.shotType = const Value.absent(),
    this.subType = const Value.absent(),
    this.gameTimeSec = const Value.absent(),
    this.half = const Value.absent(),
    this.isFastBreak = const Value.absent(),
    this.durationSec = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  EventsCompanion.insert({
    required String id,
    required String matchId,
    required String teamId,
    required String eventType,
    this.playerId = const Value.absent(),
    this.goalkeeperId = const Value.absent(),
    this.originX = const Value.absent(),
    this.originY = const Value.absent(),
    this.targetCol = const Value.absent(),
    this.targetRow = const Value.absent(),
    this.result = const Value.absent(),
    this.shotType = const Value.absent(),
    this.subType = const Value.absent(),
    this.gameTimeSec = const Value.absent(),
    this.half = const Value.absent(),
    this.isFastBreak = const Value.absent(),
    this.durationSec = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        matchId = Value(matchId),
        teamId = Value(teamId),
        eventType = Value(eventType);
  static Insertable<Event> custom({
    Expression<String>? id,
    Expression<String>? matchId,
    Expression<String>? teamId,
    Expression<String>? eventType,
    Expression<String>? playerId,
    Expression<String>? goalkeeperId,
    Expression<double>? originX,
    Expression<double>? originY,
    Expression<int>? targetCol,
    Expression<int>? targetRow,
    Expression<String>? result,
    Expression<String>? shotType,
    Expression<String>? subType,
    Expression<int>? gameTimeSec,
    Expression<int>? half,
    Expression<bool>? isFastBreak,
    Expression<int>? durationSec,
    Expression<DateTime>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (matchId != null) 'match_id': matchId,
      if (teamId != null) 'team_id': teamId,
      if (eventType != null) 'event_type': eventType,
      if (playerId != null) 'player_id': playerId,
      if (goalkeeperId != null) 'goalkeeper_id': goalkeeperId,
      if (originX != null) 'origin_x': originX,
      if (originY != null) 'origin_y': originY,
      if (targetCol != null) 'target_col': targetCol,
      if (targetRow != null) 'target_row': targetRow,
      if (result != null) 'result': result,
      if (shotType != null) 'shot_type': shotType,
      if (subType != null) 'sub_type': subType,
      if (gameTimeSec != null) 'game_time_sec': gameTimeSec,
      if (half != null) 'half': half,
      if (isFastBreak != null) 'is_fast_break': isFastBreak,
      if (durationSec != null) 'duration_sec': durationSec,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  EventsCompanion copyWith(
      {Value<String>? id,
      Value<String>? matchId,
      Value<String>? teamId,
      Value<String>? eventType,
      Value<String?>? playerId,
      Value<String?>? goalkeeperId,
      Value<double?>? originX,
      Value<double?>? originY,
      Value<int?>? targetCol,
      Value<int?>? targetRow,
      Value<String?>? result,
      Value<String?>? shotType,
      Value<String?>? subType,
      Value<int>? gameTimeSec,
      Value<int>? half,
      Value<bool>? isFastBreak,
      Value<int?>? durationSec,
      Value<DateTime>? createdAt,
      Value<int>? rowid}) {
    return EventsCompanion(
      id: id ?? this.id,
      matchId: matchId ?? this.matchId,
      teamId: teamId ?? this.teamId,
      eventType: eventType ?? this.eventType,
      playerId: playerId ?? this.playerId,
      goalkeeperId: goalkeeperId ?? this.goalkeeperId,
      originX: originX ?? this.originX,
      originY: originY ?? this.originY,
      targetCol: targetCol ?? this.targetCol,
      targetRow: targetRow ?? this.targetRow,
      result: result ?? this.result,
      shotType: shotType ?? this.shotType,
      subType: subType ?? this.subType,
      gameTimeSec: gameTimeSec ?? this.gameTimeSec,
      half: half ?? this.half,
      isFastBreak: isFastBreak ?? this.isFastBreak,
      durationSec: durationSec ?? this.durationSec,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (matchId.present) {
      map['match_id'] = Variable<String>(matchId.value);
    }
    if (teamId.present) {
      map['team_id'] = Variable<String>(teamId.value);
    }
    if (eventType.present) {
      map['event_type'] = Variable<String>(eventType.value);
    }
    if (playerId.present) {
      map['player_id'] = Variable<String>(playerId.value);
    }
    if (goalkeeperId.present) {
      map['goalkeeper_id'] = Variable<String>(goalkeeperId.value);
    }
    if (originX.present) {
      map['origin_x'] = Variable<double>(originX.value);
    }
    if (originY.present) {
      map['origin_y'] = Variable<double>(originY.value);
    }
    if (targetCol.present) {
      map['target_col'] = Variable<int>(targetCol.value);
    }
    if (targetRow.present) {
      map['target_row'] = Variable<int>(targetRow.value);
    }
    if (result.present) {
      map['result'] = Variable<String>(result.value);
    }
    if (shotType.present) {
      map['shot_type'] = Variable<String>(shotType.value);
    }
    if (subType.present) {
      map['sub_type'] = Variable<String>(subType.value);
    }
    if (gameTimeSec.present) {
      map['game_time_sec'] = Variable<int>(gameTimeSec.value);
    }
    if (half.present) {
      map['half'] = Variable<int>(half.value);
    }
    if (isFastBreak.present) {
      map['is_fast_break'] = Variable<bool>(isFastBreak.value);
    }
    if (durationSec.present) {
      map['duration_sec'] = Variable<int>(durationSec.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('EventsCompanion(')
          ..write('id: $id, ')
          ..write('matchId: $matchId, ')
          ..write('teamId: $teamId, ')
          ..write('eventType: $eventType, ')
          ..write('playerId: $playerId, ')
          ..write('goalkeeperId: $goalkeeperId, ')
          ..write('originX: $originX, ')
          ..write('originY: $originY, ')
          ..write('targetCol: $targetCol, ')
          ..write('targetRow: $targetRow, ')
          ..write('result: $result, ')
          ..write('shotType: $shotType, ')
          ..write('subType: $subType, ')
          ..write('gameTimeSec: $gameTimeSec, ')
          ..write('half: $half, ')
          ..write('isFastBreak: $isFastBreak, ')
          ..write('durationSec: $durationSec, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $TeamsTable teams = $TeamsTable(this);
  late final $PlayersTable players = $PlayersTable(this);
  late final $MatchesTable matches = $MatchesTable(this);
  late final $EventsTable events = $EventsTable(this);
  late final TeamDao teamDao = TeamDao(this as AppDatabase);
  late final PlayerDao playerDao = PlayerDao(this as AppDatabase);
  late final MatchDao matchDao = MatchDao(this as AppDatabase);
  late final EventDao eventDao = EventDao(this as AppDatabase);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities =>
      [teams, players, matches, events];
}

typedef $$TeamsTableCreateCompanionBuilder = TeamsCompanion Function({
  required String id,
  required String name,
  Value<String?> shortName,
  Value<String?> nuligaId,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
  Value<int> rowid,
});
typedef $$TeamsTableUpdateCompanionBuilder = TeamsCompanion Function({
  Value<String> id,
  Value<String> name,
  Value<String?> shortName,
  Value<String?> nuligaId,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
  Value<int> rowid,
});

final class $$TeamsTableReferences
    extends BaseReferences<_$AppDatabase, $TeamsTable, Team> {
  $$TeamsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$PlayersTable, List<Player>> _playersRefsTable(
          _$AppDatabase db) =>
      MultiTypedResultKey.fromTable(db.players,
          aliasName: $_aliasNameGenerator(db.teams.id, db.players.teamId));

  $$PlayersTableProcessedTableManager get playersRefs {
    final manager = $$PlayersTableTableManager($_db, $_db.players)
        .filter((f) => f.teamId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_playersRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$TeamsTableFilterComposer extends Composer<_$AppDatabase, $TeamsTable> {
  $$TeamsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get shortName => $composableBuilder(
      column: $table.shortName, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get nuligaId => $composableBuilder(
      column: $table.nuligaId, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnFilters(column));

  Expression<bool> playersRefs(
      Expression<bool> Function($$PlayersTableFilterComposer f) f) {
    final $$PlayersTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.players,
        getReferencedColumn: (t) => t.teamId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$PlayersTableFilterComposer(
              $db: $db,
              $table: $db.players,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$TeamsTableOrderingComposer
    extends Composer<_$AppDatabase, $TeamsTable> {
  $$TeamsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get shortName => $composableBuilder(
      column: $table.shortName, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get nuligaId => $composableBuilder(
      column: $table.nuligaId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnOrderings(column));
}

class $$TeamsTableAnnotationComposer
    extends Composer<_$AppDatabase, $TeamsTable> {
  $$TeamsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get shortName =>
      $composableBuilder(column: $table.shortName, builder: (column) => column);

  GeneratedColumn<String> get nuligaId =>
      $composableBuilder(column: $table.nuligaId, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  Expression<T> playersRefs<T extends Object>(
      Expression<T> Function($$PlayersTableAnnotationComposer a) f) {
    final $$PlayersTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.players,
        getReferencedColumn: (t) => t.teamId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$PlayersTableAnnotationComposer(
              $db: $db,
              $table: $db.players,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$TeamsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $TeamsTable,
    Team,
    $$TeamsTableFilterComposer,
    $$TeamsTableOrderingComposer,
    $$TeamsTableAnnotationComposer,
    $$TeamsTableCreateCompanionBuilder,
    $$TeamsTableUpdateCompanionBuilder,
    (Team, $$TeamsTableReferences),
    Team,
    PrefetchHooks Function({bool playersRefs})> {
  $$TeamsTableTableManager(_$AppDatabase db, $TeamsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TeamsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TeamsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TeamsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> name = const Value.absent(),
            Value<String?> shortName = const Value.absent(),
            Value<String?> nuligaId = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<DateTime> updatedAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              TeamsCompanion(
            id: id,
            name: name,
            shortName: shortName,
            nuligaId: nuligaId,
            createdAt: createdAt,
            updatedAt: updatedAt,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String name,
            Value<String?> shortName = const Value.absent(),
            Value<String?> nuligaId = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<DateTime> updatedAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              TeamsCompanion.insert(
            id: id,
            name: name,
            shortName: shortName,
            nuligaId: nuligaId,
            createdAt: createdAt,
            updatedAt: updatedAt,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) =>
                  (e.readTable(table), $$TeamsTableReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: ({playersRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (playersRefs) db.players],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (playersRefs)
                    await $_getPrefetchedData<Team, $TeamsTable, Player>(
                        currentTable: table,
                        referencedTable:
                            $$TeamsTableReferences._playersRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$TeamsTableReferences(db, table, p0).playersRefs,
                        referencedItemsForCurrentItem: (item,
                                referencedItems) =>
                            referencedItems.where((e) => e.teamId == item.id),
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$TeamsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $TeamsTable,
    Team,
    $$TeamsTableFilterComposer,
    $$TeamsTableOrderingComposer,
    $$TeamsTableAnnotationComposer,
    $$TeamsTableCreateCompanionBuilder,
    $$TeamsTableUpdateCompanionBuilder,
    (Team, $$TeamsTableReferences),
    Team,
    PrefetchHooks Function({bool playersRefs})>;
typedef $$PlayersTableCreateCompanionBuilder = PlayersCompanion Function({
  required String id,
  required String teamId,
  Value<String> firstName,
  required String lastName,
  Value<int?> jerseyNo,
  Value<String?> position,
  Value<String?> hand,
  Value<String?> nuligaId,
  Value<String?> photoUrl,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
  Value<int> rowid,
});
typedef $$PlayersTableUpdateCompanionBuilder = PlayersCompanion Function({
  Value<String> id,
  Value<String> teamId,
  Value<String> firstName,
  Value<String> lastName,
  Value<int?> jerseyNo,
  Value<String?> position,
  Value<String?> hand,
  Value<String?> nuligaId,
  Value<String?> photoUrl,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
  Value<int> rowid,
});

final class $$PlayersTableReferences
    extends BaseReferences<_$AppDatabase, $PlayersTable, Player> {
  $$PlayersTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $TeamsTable _teamIdTable(_$AppDatabase db) => db.teams
      .createAlias($_aliasNameGenerator(db.players.teamId, db.teams.id));

  $$TeamsTableProcessedTableManager get teamId {
    final $_column = $_itemColumn<String>('team_id')!;

    final manager = $$TeamsTableTableManager($_db, $_db.teams)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_teamIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$PlayersTableFilterComposer
    extends Composer<_$AppDatabase, $PlayersTable> {
  $$PlayersTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get firstName => $composableBuilder(
      column: $table.firstName, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get lastName => $composableBuilder(
      column: $table.lastName, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get jerseyNo => $composableBuilder(
      column: $table.jerseyNo, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get position => $composableBuilder(
      column: $table.position, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get hand => $composableBuilder(
      column: $table.hand, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get nuligaId => $composableBuilder(
      column: $table.nuligaId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get photoUrl => $composableBuilder(
      column: $table.photoUrl, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnFilters(column));

  $$TeamsTableFilterComposer get teamId {
    final $$TeamsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.teamId,
        referencedTable: $db.teams,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$TeamsTableFilterComposer(
              $db: $db,
              $table: $db.teams,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$PlayersTableOrderingComposer
    extends Composer<_$AppDatabase, $PlayersTable> {
  $$PlayersTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get firstName => $composableBuilder(
      column: $table.firstName, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get lastName => $composableBuilder(
      column: $table.lastName, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get jerseyNo => $composableBuilder(
      column: $table.jerseyNo, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get position => $composableBuilder(
      column: $table.position, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get hand => $composableBuilder(
      column: $table.hand, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get nuligaId => $composableBuilder(
      column: $table.nuligaId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get photoUrl => $composableBuilder(
      column: $table.photoUrl, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnOrderings(column));

  $$TeamsTableOrderingComposer get teamId {
    final $$TeamsTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.teamId,
        referencedTable: $db.teams,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$TeamsTableOrderingComposer(
              $db: $db,
              $table: $db.teams,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$PlayersTableAnnotationComposer
    extends Composer<_$AppDatabase, $PlayersTable> {
  $$PlayersTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get firstName =>
      $composableBuilder(column: $table.firstName, builder: (column) => column);

  GeneratedColumn<String> get lastName =>
      $composableBuilder(column: $table.lastName, builder: (column) => column);

  GeneratedColumn<int> get jerseyNo =>
      $composableBuilder(column: $table.jerseyNo, builder: (column) => column);

  GeneratedColumn<String> get position =>
      $composableBuilder(column: $table.position, builder: (column) => column);

  GeneratedColumn<String> get hand =>
      $composableBuilder(column: $table.hand, builder: (column) => column);

  GeneratedColumn<String> get nuligaId =>
      $composableBuilder(column: $table.nuligaId, builder: (column) => column);

  GeneratedColumn<String> get photoUrl =>
      $composableBuilder(column: $table.photoUrl, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  $$TeamsTableAnnotationComposer get teamId {
    final $$TeamsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.teamId,
        referencedTable: $db.teams,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$TeamsTableAnnotationComposer(
              $db: $db,
              $table: $db.teams,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$PlayersTableTableManager extends RootTableManager<
    _$AppDatabase,
    $PlayersTable,
    Player,
    $$PlayersTableFilterComposer,
    $$PlayersTableOrderingComposer,
    $$PlayersTableAnnotationComposer,
    $$PlayersTableCreateCompanionBuilder,
    $$PlayersTableUpdateCompanionBuilder,
    (Player, $$PlayersTableReferences),
    Player,
    PrefetchHooks Function({bool teamId})> {
  $$PlayersTableTableManager(_$AppDatabase db, $PlayersTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PlayersTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PlayersTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PlayersTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> teamId = const Value.absent(),
            Value<String> firstName = const Value.absent(),
            Value<String> lastName = const Value.absent(),
            Value<int?> jerseyNo = const Value.absent(),
            Value<String?> position = const Value.absent(),
            Value<String?> hand = const Value.absent(),
            Value<String?> nuligaId = const Value.absent(),
            Value<String?> photoUrl = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<DateTime> updatedAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              PlayersCompanion(
            id: id,
            teamId: teamId,
            firstName: firstName,
            lastName: lastName,
            jerseyNo: jerseyNo,
            position: position,
            hand: hand,
            nuligaId: nuligaId,
            photoUrl: photoUrl,
            createdAt: createdAt,
            updatedAt: updatedAt,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String teamId,
            Value<String> firstName = const Value.absent(),
            required String lastName,
            Value<int?> jerseyNo = const Value.absent(),
            Value<String?> position = const Value.absent(),
            Value<String?> hand = const Value.absent(),
            Value<String?> nuligaId = const Value.absent(),
            Value<String?> photoUrl = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<DateTime> updatedAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              PlayersCompanion.insert(
            id: id,
            teamId: teamId,
            firstName: firstName,
            lastName: lastName,
            jerseyNo: jerseyNo,
            position: position,
            hand: hand,
            nuligaId: nuligaId,
            photoUrl: photoUrl,
            createdAt: createdAt,
            updatedAt: updatedAt,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) =>
                  (e.readTable(table), $$PlayersTableReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: ({teamId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
                  T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic>>(state) {
                if (teamId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.teamId,
                    referencedTable: $$PlayersTableReferences._teamIdTable(db),
                    referencedColumn:
                        $$PlayersTableReferences._teamIdTable(db).id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ));
}

typedef $$PlayersTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $PlayersTable,
    Player,
    $$PlayersTableFilterComposer,
    $$PlayersTableOrderingComposer,
    $$PlayersTableAnnotationComposer,
    $$PlayersTableCreateCompanionBuilder,
    $$PlayersTableUpdateCompanionBuilder,
    (Player, $$PlayersTableReferences),
    Player,
    PrefetchHooks Function({bool teamId})>;
typedef $$MatchesTableCreateCompanionBuilder = MatchesCompanion Function({
  required String id,
  required String homeTeamId,
  required String awayTeamId,
  required DateTime matchDate,
  Value<int> homeScore,
  Value<int> awayScore,
  Value<int> half,
  Value<String> status,
  Value<String?> venue,
  Value<String?> competition,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
  Value<int> rowid,
});
typedef $$MatchesTableUpdateCompanionBuilder = MatchesCompanion Function({
  Value<String> id,
  Value<String> homeTeamId,
  Value<String> awayTeamId,
  Value<DateTime> matchDate,
  Value<int> homeScore,
  Value<int> awayScore,
  Value<int> half,
  Value<String> status,
  Value<String?> venue,
  Value<String?> competition,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
  Value<int> rowid,
});

final class $$MatchesTableReferences
    extends BaseReferences<_$AppDatabase, $MatchesTable, Matche> {
  $$MatchesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $TeamsTable _homeTeamIdTable(_$AppDatabase db) => db.teams
      .createAlias($_aliasNameGenerator(db.matches.homeTeamId, db.teams.id));

  $$TeamsTableProcessedTableManager get homeTeamId {
    final $_column = $_itemColumn<String>('home_team_id')!;

    final manager = $$TeamsTableTableManager($_db, $_db.teams)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_homeTeamIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static $TeamsTable _awayTeamIdTable(_$AppDatabase db) => db.teams
      .createAlias($_aliasNameGenerator(db.matches.awayTeamId, db.teams.id));

  $$TeamsTableProcessedTableManager get awayTeamId {
    final $_column = $_itemColumn<String>('away_team_id')!;

    final manager = $$TeamsTableTableManager($_db, $_db.teams)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_awayTeamIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static MultiTypedResultKey<$EventsTable, List<Event>> _eventsRefsTable(
          _$AppDatabase db) =>
      MultiTypedResultKey.fromTable(db.events,
          aliasName: $_aliasNameGenerator(db.matches.id, db.events.matchId));

  $$EventsTableProcessedTableManager get eventsRefs {
    final manager = $$EventsTableTableManager($_db, $_db.events)
        .filter((f) => f.matchId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_eventsRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$MatchesTableFilterComposer
    extends Composer<_$AppDatabase, $MatchesTable> {
  $$MatchesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get matchDate => $composableBuilder(
      column: $table.matchDate, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get homeScore => $composableBuilder(
      column: $table.homeScore, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get awayScore => $composableBuilder(
      column: $table.awayScore, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get half => $composableBuilder(
      column: $table.half, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get status => $composableBuilder(
      column: $table.status, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get venue => $composableBuilder(
      column: $table.venue, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get competition => $composableBuilder(
      column: $table.competition, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnFilters(column));

  $$TeamsTableFilterComposer get homeTeamId {
    final $$TeamsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.homeTeamId,
        referencedTable: $db.teams,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$TeamsTableFilterComposer(
              $db: $db,
              $table: $db.teams,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$TeamsTableFilterComposer get awayTeamId {
    final $$TeamsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.awayTeamId,
        referencedTable: $db.teams,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$TeamsTableFilterComposer(
              $db: $db,
              $table: $db.teams,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  Expression<bool> eventsRefs(
      Expression<bool> Function($$EventsTableFilterComposer f) f) {
    final $$EventsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.events,
        getReferencedColumn: (t) => t.matchId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$EventsTableFilterComposer(
              $db: $db,
              $table: $db.events,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$MatchesTableOrderingComposer
    extends Composer<_$AppDatabase, $MatchesTable> {
  $$MatchesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get matchDate => $composableBuilder(
      column: $table.matchDate, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get homeScore => $composableBuilder(
      column: $table.homeScore, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get awayScore => $composableBuilder(
      column: $table.awayScore, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get half => $composableBuilder(
      column: $table.half, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get status => $composableBuilder(
      column: $table.status, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get venue => $composableBuilder(
      column: $table.venue, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get competition => $composableBuilder(
      column: $table.competition, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnOrderings(column));

  $$TeamsTableOrderingComposer get homeTeamId {
    final $$TeamsTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.homeTeamId,
        referencedTable: $db.teams,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$TeamsTableOrderingComposer(
              $db: $db,
              $table: $db.teams,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$TeamsTableOrderingComposer get awayTeamId {
    final $$TeamsTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.awayTeamId,
        referencedTable: $db.teams,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$TeamsTableOrderingComposer(
              $db: $db,
              $table: $db.teams,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$MatchesTableAnnotationComposer
    extends Composer<_$AppDatabase, $MatchesTable> {
  $$MatchesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get matchDate =>
      $composableBuilder(column: $table.matchDate, builder: (column) => column);

  GeneratedColumn<int> get homeScore =>
      $composableBuilder(column: $table.homeScore, builder: (column) => column);

  GeneratedColumn<int> get awayScore =>
      $composableBuilder(column: $table.awayScore, builder: (column) => column);

  GeneratedColumn<int> get half =>
      $composableBuilder(column: $table.half, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<String> get venue =>
      $composableBuilder(column: $table.venue, builder: (column) => column);

  GeneratedColumn<String> get competition => $composableBuilder(
      column: $table.competition, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  $$TeamsTableAnnotationComposer get homeTeamId {
    final $$TeamsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.homeTeamId,
        referencedTable: $db.teams,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$TeamsTableAnnotationComposer(
              $db: $db,
              $table: $db.teams,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$TeamsTableAnnotationComposer get awayTeamId {
    final $$TeamsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.awayTeamId,
        referencedTable: $db.teams,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$TeamsTableAnnotationComposer(
              $db: $db,
              $table: $db.teams,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  Expression<T> eventsRefs<T extends Object>(
      Expression<T> Function($$EventsTableAnnotationComposer a) f) {
    final $$EventsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.events,
        getReferencedColumn: (t) => t.matchId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$EventsTableAnnotationComposer(
              $db: $db,
              $table: $db.events,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$MatchesTableTableManager extends RootTableManager<
    _$AppDatabase,
    $MatchesTable,
    Matche,
    $$MatchesTableFilterComposer,
    $$MatchesTableOrderingComposer,
    $$MatchesTableAnnotationComposer,
    $$MatchesTableCreateCompanionBuilder,
    $$MatchesTableUpdateCompanionBuilder,
    (Matche, $$MatchesTableReferences),
    Matche,
    PrefetchHooks Function(
        {bool homeTeamId, bool awayTeamId, bool eventsRefs})> {
  $$MatchesTableTableManager(_$AppDatabase db, $MatchesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MatchesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MatchesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MatchesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> homeTeamId = const Value.absent(),
            Value<String> awayTeamId = const Value.absent(),
            Value<DateTime> matchDate = const Value.absent(),
            Value<int> homeScore = const Value.absent(),
            Value<int> awayScore = const Value.absent(),
            Value<int> half = const Value.absent(),
            Value<String> status = const Value.absent(),
            Value<String?> venue = const Value.absent(),
            Value<String?> competition = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<DateTime> updatedAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              MatchesCompanion(
            id: id,
            homeTeamId: homeTeamId,
            awayTeamId: awayTeamId,
            matchDate: matchDate,
            homeScore: homeScore,
            awayScore: awayScore,
            half: half,
            status: status,
            venue: venue,
            competition: competition,
            createdAt: createdAt,
            updatedAt: updatedAt,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String homeTeamId,
            required String awayTeamId,
            required DateTime matchDate,
            Value<int> homeScore = const Value.absent(),
            Value<int> awayScore = const Value.absent(),
            Value<int> half = const Value.absent(),
            Value<String> status = const Value.absent(),
            Value<String?> venue = const Value.absent(),
            Value<String?> competition = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<DateTime> updatedAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              MatchesCompanion.insert(
            id: id,
            homeTeamId: homeTeamId,
            awayTeamId: awayTeamId,
            matchDate: matchDate,
            homeScore: homeScore,
            awayScore: awayScore,
            half: half,
            status: status,
            venue: venue,
            competition: competition,
            createdAt: createdAt,
            updatedAt: updatedAt,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) =>
                  (e.readTable(table), $$MatchesTableReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: (
              {homeTeamId = false, awayTeamId = false, eventsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (eventsRefs) db.events],
              addJoins: <
                  T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic>>(state) {
                if (homeTeamId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.homeTeamId,
                    referencedTable:
                        $$MatchesTableReferences._homeTeamIdTable(db),
                    referencedColumn:
                        $$MatchesTableReferences._homeTeamIdTable(db).id,
                  ) as T;
                }
                if (awayTeamId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.awayTeamId,
                    referencedTable:
                        $$MatchesTableReferences._awayTeamIdTable(db),
                    referencedColumn:
                        $$MatchesTableReferences._awayTeamIdTable(db).id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [
                  if (eventsRefs)
                    await $_getPrefetchedData<Matche, $MatchesTable, Event>(
                        currentTable: table,
                        referencedTable:
                            $$MatchesTableReferences._eventsRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$MatchesTableReferences(db, table, p0).eventsRefs,
                        referencedItemsForCurrentItem: (item,
                                referencedItems) =>
                            referencedItems.where((e) => e.matchId == item.id),
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$MatchesTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $MatchesTable,
    Matche,
    $$MatchesTableFilterComposer,
    $$MatchesTableOrderingComposer,
    $$MatchesTableAnnotationComposer,
    $$MatchesTableCreateCompanionBuilder,
    $$MatchesTableUpdateCompanionBuilder,
    (Matche, $$MatchesTableReferences),
    Matche,
    PrefetchHooks Function(
        {bool homeTeamId, bool awayTeamId, bool eventsRefs})>;
typedef $$EventsTableCreateCompanionBuilder = EventsCompanion Function({
  required String id,
  required String matchId,
  required String teamId,
  required String eventType,
  Value<String?> playerId,
  Value<String?> goalkeeperId,
  Value<double?> originX,
  Value<double?> originY,
  Value<int?> targetCol,
  Value<int?> targetRow,
  Value<String?> result,
  Value<String?> shotType,
  Value<String?> subType,
  Value<int> gameTimeSec,
  Value<int> half,
  Value<bool> isFastBreak,
  Value<int?> durationSec,
  Value<DateTime> createdAt,
  Value<int> rowid,
});
typedef $$EventsTableUpdateCompanionBuilder = EventsCompanion Function({
  Value<String> id,
  Value<String> matchId,
  Value<String> teamId,
  Value<String> eventType,
  Value<String?> playerId,
  Value<String?> goalkeeperId,
  Value<double?> originX,
  Value<double?> originY,
  Value<int?> targetCol,
  Value<int?> targetRow,
  Value<String?> result,
  Value<String?> shotType,
  Value<String?> subType,
  Value<int> gameTimeSec,
  Value<int> half,
  Value<bool> isFastBreak,
  Value<int?> durationSec,
  Value<DateTime> createdAt,
  Value<int> rowid,
});

final class $$EventsTableReferences
    extends BaseReferences<_$AppDatabase, $EventsTable, Event> {
  $$EventsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $MatchesTable _matchIdTable(_$AppDatabase db) => db.matches
      .createAlias($_aliasNameGenerator(db.events.matchId, db.matches.id));

  $$MatchesTableProcessedTableManager get matchId {
    final $_column = $_itemColumn<String>('match_id')!;

    final manager = $$MatchesTableTableManager($_db, $_db.matches)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_matchIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$EventsTableFilterComposer
    extends Composer<_$AppDatabase, $EventsTable> {
  $$EventsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get teamId => $composableBuilder(
      column: $table.teamId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get eventType => $composableBuilder(
      column: $table.eventType, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get playerId => $composableBuilder(
      column: $table.playerId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get goalkeeperId => $composableBuilder(
      column: $table.goalkeeperId, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get originX => $composableBuilder(
      column: $table.originX, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get originY => $composableBuilder(
      column: $table.originY, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get targetCol => $composableBuilder(
      column: $table.targetCol, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get targetRow => $composableBuilder(
      column: $table.targetRow, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get result => $composableBuilder(
      column: $table.result, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get shotType => $composableBuilder(
      column: $table.shotType, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get subType => $composableBuilder(
      column: $table.subType, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get gameTimeSec => $composableBuilder(
      column: $table.gameTimeSec, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get half => $composableBuilder(
      column: $table.half, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isFastBreak => $composableBuilder(
      column: $table.isFastBreak, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get durationSec => $composableBuilder(
      column: $table.durationSec, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  $$MatchesTableFilterComposer get matchId {
    final $$MatchesTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.matchId,
        referencedTable: $db.matches,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$MatchesTableFilterComposer(
              $db: $db,
              $table: $db.matches,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$EventsTableOrderingComposer
    extends Composer<_$AppDatabase, $EventsTable> {
  $$EventsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get teamId => $composableBuilder(
      column: $table.teamId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get eventType => $composableBuilder(
      column: $table.eventType, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get playerId => $composableBuilder(
      column: $table.playerId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get goalkeeperId => $composableBuilder(
      column: $table.goalkeeperId,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get originX => $composableBuilder(
      column: $table.originX, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get originY => $composableBuilder(
      column: $table.originY, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get targetCol => $composableBuilder(
      column: $table.targetCol, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get targetRow => $composableBuilder(
      column: $table.targetRow, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get result => $composableBuilder(
      column: $table.result, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get shotType => $composableBuilder(
      column: $table.shotType, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get subType => $composableBuilder(
      column: $table.subType, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get gameTimeSec => $composableBuilder(
      column: $table.gameTimeSec, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get half => $composableBuilder(
      column: $table.half, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isFastBreak => $composableBuilder(
      column: $table.isFastBreak, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get durationSec => $composableBuilder(
      column: $table.durationSec, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  $$MatchesTableOrderingComposer get matchId {
    final $$MatchesTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.matchId,
        referencedTable: $db.matches,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$MatchesTableOrderingComposer(
              $db: $db,
              $table: $db.matches,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$EventsTableAnnotationComposer
    extends Composer<_$AppDatabase, $EventsTable> {
  $$EventsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get teamId =>
      $composableBuilder(column: $table.teamId, builder: (column) => column);

  GeneratedColumn<String> get eventType =>
      $composableBuilder(column: $table.eventType, builder: (column) => column);

  GeneratedColumn<String> get playerId =>
      $composableBuilder(column: $table.playerId, builder: (column) => column);

  GeneratedColumn<String> get goalkeeperId => $composableBuilder(
      column: $table.goalkeeperId, builder: (column) => column);

  GeneratedColumn<double> get originX =>
      $composableBuilder(column: $table.originX, builder: (column) => column);

  GeneratedColumn<double> get originY =>
      $composableBuilder(column: $table.originY, builder: (column) => column);

  GeneratedColumn<int> get targetCol =>
      $composableBuilder(column: $table.targetCol, builder: (column) => column);

  GeneratedColumn<int> get targetRow =>
      $composableBuilder(column: $table.targetRow, builder: (column) => column);

  GeneratedColumn<String> get result =>
      $composableBuilder(column: $table.result, builder: (column) => column);

  GeneratedColumn<String> get shotType =>
      $composableBuilder(column: $table.shotType, builder: (column) => column);

  GeneratedColumn<String> get subType =>
      $composableBuilder(column: $table.subType, builder: (column) => column);

  GeneratedColumn<int> get gameTimeSec => $composableBuilder(
      column: $table.gameTimeSec, builder: (column) => column);

  GeneratedColumn<int> get half =>
      $composableBuilder(column: $table.half, builder: (column) => column);

  GeneratedColumn<bool> get isFastBreak => $composableBuilder(
      column: $table.isFastBreak, builder: (column) => column);

  GeneratedColumn<int> get durationSec => $composableBuilder(
      column: $table.durationSec, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$MatchesTableAnnotationComposer get matchId {
    final $$MatchesTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.matchId,
        referencedTable: $db.matches,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$MatchesTableAnnotationComposer(
              $db: $db,
              $table: $db.matches,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$EventsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $EventsTable,
    Event,
    $$EventsTableFilterComposer,
    $$EventsTableOrderingComposer,
    $$EventsTableAnnotationComposer,
    $$EventsTableCreateCompanionBuilder,
    $$EventsTableUpdateCompanionBuilder,
    (Event, $$EventsTableReferences),
    Event,
    PrefetchHooks Function({bool matchId})> {
  $$EventsTableTableManager(_$AppDatabase db, $EventsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$EventsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$EventsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$EventsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> matchId = const Value.absent(),
            Value<String> teamId = const Value.absent(),
            Value<String> eventType = const Value.absent(),
            Value<String?> playerId = const Value.absent(),
            Value<String?> goalkeeperId = const Value.absent(),
            Value<double?> originX = const Value.absent(),
            Value<double?> originY = const Value.absent(),
            Value<int?> targetCol = const Value.absent(),
            Value<int?> targetRow = const Value.absent(),
            Value<String?> result = const Value.absent(),
            Value<String?> shotType = const Value.absent(),
            Value<String?> subType = const Value.absent(),
            Value<int> gameTimeSec = const Value.absent(),
            Value<int> half = const Value.absent(),
            Value<bool> isFastBreak = const Value.absent(),
            Value<int?> durationSec = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              EventsCompanion(
            id: id,
            matchId: matchId,
            teamId: teamId,
            eventType: eventType,
            playerId: playerId,
            goalkeeperId: goalkeeperId,
            originX: originX,
            originY: originY,
            targetCol: targetCol,
            targetRow: targetRow,
            result: result,
            shotType: shotType,
            subType: subType,
            gameTimeSec: gameTimeSec,
            half: half,
            isFastBreak: isFastBreak,
            durationSec: durationSec,
            createdAt: createdAt,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String matchId,
            required String teamId,
            required String eventType,
            Value<String?> playerId = const Value.absent(),
            Value<String?> goalkeeperId = const Value.absent(),
            Value<double?> originX = const Value.absent(),
            Value<double?> originY = const Value.absent(),
            Value<int?> targetCol = const Value.absent(),
            Value<int?> targetRow = const Value.absent(),
            Value<String?> result = const Value.absent(),
            Value<String?> shotType = const Value.absent(),
            Value<String?> subType = const Value.absent(),
            Value<int> gameTimeSec = const Value.absent(),
            Value<int> half = const Value.absent(),
            Value<bool> isFastBreak = const Value.absent(),
            Value<int?> durationSec = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              EventsCompanion.insert(
            id: id,
            matchId: matchId,
            teamId: teamId,
            eventType: eventType,
            playerId: playerId,
            goalkeeperId: goalkeeperId,
            originX: originX,
            originY: originY,
            targetCol: targetCol,
            targetRow: targetRow,
            result: result,
            shotType: shotType,
            subType: subType,
            gameTimeSec: gameTimeSec,
            half: half,
            isFastBreak: isFastBreak,
            durationSec: durationSec,
            createdAt: createdAt,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) =>
                  (e.readTable(table), $$EventsTableReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: ({matchId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
                  T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic>>(state) {
                if (matchId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.matchId,
                    referencedTable: $$EventsTableReferences._matchIdTable(db),
                    referencedColumn:
                        $$EventsTableReferences._matchIdTable(db).id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ));
}

typedef $$EventsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $EventsTable,
    Event,
    $$EventsTableFilterComposer,
    $$EventsTableOrderingComposer,
    $$EventsTableAnnotationComposer,
    $$EventsTableCreateCompanionBuilder,
    $$EventsTableUpdateCompanionBuilder,
    (Event, $$EventsTableReferences),
    Event,
    PrefetchHooks Function({bool matchId})>;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$TeamsTableTableManager get teams =>
      $$TeamsTableTableManager(_db, _db.teams);
  $$PlayersTableTableManager get players =>
      $$PlayersTableTableManager(_db, _db.players);
  $$MatchesTableTableManager get matches =>
      $$MatchesTableTableManager(_db, _db.matches);
  $$EventsTableTableManager get events =>
      $$EventsTableTableManager(_db, _db.events);
}

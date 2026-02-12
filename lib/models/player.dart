import 'package:equatable/equatable.dart';

/// A handball player.
class Player extends Equatable {
  final String id;
  final String teamId;
  final String firstName;
  final String lastName;
  final int? jerseyNo;
  final String? position; // GK, LW, LB, CB, RB, RW, PV
  final String? hand;     // L, R, BOTH
  final String? nuligaId;
  final String? photoUrl;
  final DateTime createdAt;
  final DateTime updatedAt;

  const Player({
    required this.id,
    required this.teamId,
    required this.firstName,
    required this.lastName,
    this.jerseyNo,
    this.position,
    this.hand,
    this.nuligaId,
    this.photoUrl,
    required this.createdAt,
    required this.updatedAt,
  });

  String get fullName => '$firstName $lastName';
  String get displayName => jerseyNo != null ? '#$jerseyNo $lastName' : lastName;
  bool get isGoalkeeper => position == 'GK';

  @override
  List<Object?> get props => [id];

  Player copyWith({
    String? firstName,
    String? lastName,
    int? jerseyNo,
    String? position,
    String? hand,
    String? nuligaId,
    String? photoUrl,
  }) {
    return Player(
      id: id,
      teamId: teamId,
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,
      jerseyNo: jerseyNo ?? this.jerseyNo,
      position: position ?? this.position,
      hand: hand ?? this.hand,
      nuligaId: nuligaId ?? this.nuligaId,
      photoUrl: photoUrl ?? this.photoUrl,
      createdAt: createdAt,
      updatedAt: DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'team_id': teamId,
    'first_name': firstName,
    'last_name': lastName,
    'jersey_no': jerseyNo,
    'position': position,
    'hand': hand,
    'nuliga_id': nuligaId,
    'photo_url': photoUrl,
    'created_at': createdAt.toIso8601String(),
    'updated_at': updatedAt.toIso8601String(),
  };

  factory Player.fromJson(Map<String, dynamic> json) => Player(
    id: json['id'] as String,
    teamId: json['team_id'] as String,
    firstName: json['first_name'] as String,
    lastName: json['last_name'] as String,
    jerseyNo: json['jersey_no'] as int?,
    position: json['position'] as String?,
    hand: json['hand'] as String?,
    nuligaId: json['nuliga_id'] as String?,
    photoUrl: json['photo_url'] as String?,
    createdAt: DateTime.parse(json['created_at'] as String),
    updatedAt: DateTime.parse(json['updated_at'] as String),
  );
}

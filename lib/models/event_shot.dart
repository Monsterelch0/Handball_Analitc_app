import 'package:equatable/equatable.dart';
import 'match_event.dart';

/// A shot event — the core analytics record.
///
/// Links a [shooterId] and [goalkeeperId] on every event,
/// enabling the "Inverse-Goalkeeper" relational model.
class EventShot extends Equatable implements MatchEvent {
  @override
  final String id;
  @override
  final String matchId;
  @override
  final String teamId;

  // The Defensive Pivot: shooter ↔ goalkeeper
  final String shooterId;
  final String? goalkeeperId;
  final String? assistPlayerId; // New: Assist tracking

  // Spatial: court origin (metres)
  final double originX; // 0–40 m
  final double originY; // 0–20 m
  
  // Spatial: goal-target grid (3×3)
  final int targetCol; // 0–2
  final int targetRow; // 0–2

  // Context
  final String result;    // goal, save, miss, post, block
  final String? shotType; // standing, jump, spin, hip, penalty, fast_break, counter
  @override
  final int gameTimeSec;
  @override
  final int half;
  final bool isFastBreak;

  // Sync
  final bool synced;
  final DateTime createdAt;

  const EventShot({
    required this.id,
    required this.matchId,
    required this.teamId,
    required this.shooterId,
    this.goalkeeperId,
    this.assistPlayerId,
    required this.originX,
    required this.originY,
    required this.targetCol,
    required this.targetRow,
    required this.result,
    this.shotType,
    this.gameTimeSec = 0,
    this.half = 1,
    this.isFastBreak = false,
    this.synced = false,
    required this.createdAt,
  });

  /// Human-readable goal zone label.
  String get targetZoneLabel {
    const rows = ['Oben', 'Mitte', 'Unten'];
    const cols = ['Links', 'Mitte', 'Rechts'];
    return '${rows[targetRow]} ${cols[targetCol]}';
  }

  bool get isGoal => result == 'goal';
  
  @override
  String get label => isGoal ? 'Tor' : 'Wurf';
  
  @override
  bool get isHomeTeam => false; // Requires context, will leave partial or handle in logic

  @override
  List<Object?> get props => [id];

  EventShot copyWith({
    String? teamId,
    String? goalkeeperId,
    String? assistPlayerId,
    String? result,
    String? shotType,
    int? gameTimeSec,
    int? half,
    bool? isFastBreak,
    bool? synced,
  }) {
    return EventShot(
      id: id,
      matchId: matchId,
      teamId: teamId ?? this.teamId,
      shooterId: shooterId,
      goalkeeperId: goalkeeperId ?? this.goalkeeperId,
      assistPlayerId: assistPlayerId ?? this.assistPlayerId,
      originX: originX,
      originY: originY,
      targetCol: targetCol,
      targetRow: targetRow,
      result: result ?? this.result,
      shotType: shotType ?? this.shotType,
      gameTimeSec: gameTimeSec ?? this.gameTimeSec,
      half: half ?? this.half,
      isFastBreak: isFastBreak ?? this.isFastBreak,
      synced: synced ?? this.synced,
      createdAt: createdAt,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'match_id': matchId,
    'team_id': teamId,
    'shooter_id': shooterId,
    'goalkeeper_id': goalkeeperId,
    'assist_player_id': assistPlayerId,
    'origin_x': originX,
    'origin_y': originY,
    'target_col': targetCol,
    'target_row': targetRow,
    'result': result,
    'shot_type': shotType,
    'game_time_sec': gameTimeSec,
    'half': half,
    'is_fast_break': isFastBreak,
    'synced': synced,
    'created_at': createdAt.toIso8601String(),
  };

  factory EventShot.fromJson(Map<String, dynamic> json) => EventShot(
    id: json['id'] as String,
    matchId: json['match_id'] as String,
    teamId: json['team_id'] as String? ?? 'unknown',
    shooterId: json['shooter_id'] as String,
    goalkeeperId: json['goalkeeper_id'] as String?,
    assistPlayerId: json['assist_player_id'] as String?,
    originX: (json['origin_x'] as num).toDouble(),
    originY: (json['origin_y'] as num).toDouble(),
    targetCol: (json['target_col'] as num).toInt(),
    targetRow: (json['target_row'] as num).toInt(),
    result: json['result'] as String,
    shotType: json['shot_type'] as String?,
    gameTimeSec: (json['game_time_sec'] as num?)?.toInt() ?? 0,
    half: (json['half'] as num?)?.toInt() ?? 1,
    isFastBreak: json['is_fast_break'] as bool? ?? false,
    synced: json['synced'] as bool? ?? false,
    createdAt: DateTime.parse(json['created_at'] as String),
  );
}

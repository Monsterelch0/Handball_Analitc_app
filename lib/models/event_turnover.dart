import 'match_event.dart';
import 'constants.dart';

class EventTurnover extends MatchEvent { // Changed to extends MatchEvent (using Equatable via MatchEvent)
  @override
  final String id;
  @override
  final String matchId;
  @override
  final String teamId;
  final String? playerId; // Nullable if team turnover
  final TurnoverType type;
  @override
  final int gameTimeSec;
  @override
  final int half;
  final double courtX;
  final double courtY;

  EventTurnover({
    required this.id,
    required this.matchId,
    required this.teamId,
    this.playerId,
    required this.type,
    required this.gameTimeSec,
    required this.half,
    required this.courtX,
    required this.courtY,
  });

  @override
  String get label => type.label;

  @override
  bool get isHomeTeam => false; // Needs logic to check against match.homeTeamId

  @override
  List<Object?> get props => [id];

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'matchId': matchId,
      'teamId': teamId,
      'playerId': playerId,
      'type': type.name,
      'gameTimeSec': gameTimeSec,
      'half': half,
      'courtX': courtX,
      'courtY': courtY,
    };
  }

  factory EventTurnover.fromMap(Map<String, dynamic> map) {
    return EventTurnover(
      id: map['id'],
      matchId: map['matchId'],
      teamId: map['teamId'],
      playerId: map['playerId'],
      type: TurnoverType.values.firstWhere((e) => e.name == map['type']),
      gameTimeSec: map['gameTimeSec'],
      half: map['half'],
      courtX: map['courtX'],
      courtY: map['courtY'],
    );
  }
}

enum TurnoverType {
  badPass,
  steps,
  offensiveFoul,
  doubleDribble,
  passivePlay,
  lostBall,
  other;

  String get label {
    switch (this) {
      case TurnoverType.badPass: return 'Fehlpass';
      case TurnoverType.steps: return 'Schrittfehler';
      case TurnoverType.offensiveFoul: return 'Stürmerfoul';
      case TurnoverType.doubleDribble: return 'Doppeldribbling';
      case TurnoverType.passivePlay: return 'Passivspiel';
      case TurnoverType.lostBall: return 'Ballverlust';
      case TurnoverType.other: return 'Sonstiges';
    }
  }
}

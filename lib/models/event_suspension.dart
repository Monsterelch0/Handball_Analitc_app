import 'match_event.dart';

class EventSuspension extends MatchEvent {
  @override
  final String id;
  @override
  final String matchId;
  @override
  final String teamId;
  final String? playerId; // Nullable for team officials
  final SuspensionType type;
  @override
  final int gameTimeSec;
  @override
  final int half;
  final int durationSec; // e.g. 120 for 2min

  EventSuspension({
    required this.id,
    required this.matchId,
    required this.teamId,
    this.playerId,
    required this.type,
    required this.gameTimeSec,
    required this.half,
    required this.durationSec,
  });

  @override
  String get label => type.label;

  @override
  bool get isHomeTeam => false; // Needs logic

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
      'durationSec': durationSec,
    };
  }

  factory EventSuspension.fromMap(Map<String, dynamic> map) {
    return EventSuspension(
      id: map['id'],
      matchId: map['matchId'],
      teamId: map['teamId'],
      playerId: map['playerId'],
      type: SuspensionType.values.firstWhere((e) => e.name == map['type']),
      gameTimeSec: map['gameTimeSec'],
      half: map['half'],
      durationSec: map['durationSec'],
    );
  }
}

enum SuspensionType {
  yellowCard,
  twoMinute,
  redCard,
  blueCard;

  String get label {
    switch (this) {
      case SuspensionType.yellowCard: return 'Gelbe Karte';
      case SuspensionType.twoMinute: return '2 Minuten';
      case SuspensionType.redCard: return 'Rote Karte';
      case SuspensionType.blueCard: return 'Blaue Karte';
    }
  }
}

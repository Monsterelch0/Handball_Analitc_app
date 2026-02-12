import 'package:equatable/equatable.dart';

/// A handball match.
class Match extends Equatable {
  final String id;
  final String homeTeamId;
  final String awayTeamId;
  final DateTime matchDate;
  final String? venue;
  final int homeScore;
  final int awayScore;
  final int half;
  final String status; // scheduled, live, completed
  final String? nuligaMatchId;
  final String? source; // manual, nuliga, ics
  final DateTime createdAt;
  final DateTime updatedAt;

  const Match({
    required this.id,
    required this.homeTeamId,
    required this.awayTeamId,
    required this.matchDate,
    this.venue,
    this.homeScore = 0,
    this.awayScore = 0,
    this.half = 1,
    this.status = 'scheduled',
    this.nuligaMatchId,
    this.source,
    required this.createdAt,
    required this.updatedAt,
  });

  bool get isLive => status == 'live';
  bool get isCompleted => status == 'completed';
  String get scoreDisplay => '$homeScore : $awayScore';

  @override
  List<Object?> get props => [id];

  Match copyWith({
    int? homeScore,
    int? awayScore,
    int? half,
    String? status,
    String? venue,
  }) {
    return Match(
      id: id,
      homeTeamId: homeTeamId,
      awayTeamId: awayTeamId,
      matchDate: matchDate,
      venue: venue ?? this.venue,
      homeScore: homeScore ?? this.homeScore,
      awayScore: awayScore ?? this.awayScore,
      half: half ?? this.half,
      status: status ?? this.status,
      nuligaMatchId: nuligaMatchId,
      source: source,
      createdAt: createdAt,
      updatedAt: DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'home_team_id': homeTeamId,
    'away_team_id': awayTeamId,
    'match_date': matchDate.toIso8601String(),
    'venue': venue,
    'home_score': homeScore,
    'away_score': awayScore,
    'half': half,
    'status': status,
    'nuliga_match_id': nuligaMatchId,
    'source': source,
    'created_at': createdAt.toIso8601String(),
    'updated_at': updatedAt.toIso8601String(),
  };

  factory Match.fromJson(Map<String, dynamic> json) => Match(
    id: json['id'] as String,
    homeTeamId: json['home_team_id'] as String,
    awayTeamId: json['away_team_id'] as String,
    matchDate: DateTime.parse(json['match_date'] as String),
    venue: json['venue'] as String?,
    homeScore: (json['home_score'] as num?)?.toInt() ?? 0,
    awayScore: (json['away_score'] as num?)?.toInt() ?? 0,
    half: (json['half'] as num?)?.toInt() ?? 1,
    status: json['status'] as String? ?? 'scheduled',
    nuligaMatchId: json['nuliga_match_id'] as String?,
    source: json['source'] as String?,
    createdAt: DateTime.parse(json['created_at'] as String),
    updatedAt: DateTime.parse(json['updated_at'] as String),
  );
}

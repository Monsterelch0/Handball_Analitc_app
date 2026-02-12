import 'package:equatable/equatable.dart';

/// A handball team.
class Team extends Equatable {
  final String id;
  final String name;
  final String? clubCode;
  final String? league;
  final String? season;
  final String? logoUrl;
  final DateTime createdAt;
  final DateTime updatedAt;

  const Team({
    required this.id,
    required this.name,
    this.clubCode,
    this.league,
    this.season,
    this.logoUrl,
    required this.createdAt,
    required this.updatedAt,
  });

  @override
  List<Object?> get props => [id];

  Team copyWith({
    String? name,
    String? clubCode,
    String? league,
    String? season,
    String? logoUrl,
  }) {
    return Team(
      id: id,
      name: name ?? this.name,
      clubCode: clubCode ?? this.clubCode,
      league: league ?? this.league,
      season: season ?? this.season,
      logoUrl: logoUrl ?? this.logoUrl,
      createdAt: createdAt,
      updatedAt: DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'club_code': clubCode,
    'league': league,
    'season': season,
    'logo_url': logoUrl,
    'created_at': createdAt.toIso8601String(),
    'updated_at': updatedAt.toIso8601String(),
  };

  factory Team.fromJson(Map<String, dynamic> json) => Team(
    id: json['id'] as String,
    name: json['name'] as String,
    clubCode: json['club_code'] as String?,
    league: json['league'] as String?,
    season: json['season'] as String?,
    logoUrl: json['logo_url'] as String?,
    createdAt: DateTime.parse(json['created_at'] as String),
    updatedAt: DateTime.parse(json['updated_at'] as String),
  );
}

import 'package:equatable/equatable.dart';

abstract class MatchEvent extends Equatable {
  String get id;
  String get matchId;
  String get teamId; // Calculated for shots based on shooter
  int get gameTimeSec;
  int get half;
  
  // Display helpers
  String get label;
  bool get isHomeTeam; // Needs context or data to determine

  @override
  List<Object?> get props => [id, matchId, gameTimeSec];
}

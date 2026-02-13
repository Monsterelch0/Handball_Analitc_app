import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';
import '../models/models.dart';
import '../widgets/interactive_court.dart';

/// Which team is currently attacking (= whose shooter we're tracking).
enum AttackingTeam { home, away }

/// Holds the live state of the Match Engine during data entry.
///
/// Flow: tap court → select goal zone → pick result → confirm → saved.
class MatchEngineState extends ChangeNotifier {
  final String matchId;
  final List<Player> homePlayers;
  final List<Player> awayPlayers;

  // ── Team toggle ────────────────────────────────────────────
  AttackingTeam _attackingTeam = AttackingTeam.home;

  // Current entry state
  Offset? _courtTap;       // (x, y) in metres
  ({int col, int row})? _goalZone;
  String? _shotType;
  String? _result;
  Player? _selectedShooter;
  Player? _selectedKeeper;

  // Accumulated events
  final List<MatchEvent> _events = [];

  // Match clock
  int _elapsedSeconds = 0;
  int _currentHalf = 1;

  // Team-specific persistent state
  Player? _lastHomeKeeper;
  Player? _lastAwayKeeper;

  MatchEngineState({
    required this.matchId,
    required this.homePlayers,
    required this.awayPlayers,
  }) {
    // Initialize default keepers
    _lastHomeKeeper = homePlayers.where((p) => p.isGoalkeeper).firstOrNull;
    _lastAwayKeeper = awayPlayers.where((p) => p.isGoalkeeper).firstOrNull;

    // Set initial goalkeeper (Away team defends first as Home attacks)
    _selectedKeeper = _lastAwayKeeper;
  }

  // ── Getters ──────────────────────────────────────────────
  AttackingTeam get attackingTeam => _attackingTeam;
  Offset? get courtTap => _courtTap;
  ({int col, int row})? get goalZone => _goalZone;
  String? get shotType => _shotType;
  String? get result => _result;
  Player? get selectedShooter => _selectedShooter;
  Player? get selectedKeeper => _selectedKeeper;
  List<MatchEvent> get events => List.unmodifiable(_events);
  int get elapsedSeconds => _elapsedSeconds;
  int get currentHalf => _currentHalf;

  /// Current attacking roster (field players only, no GK).
  List<Player> get attackingRoster {
    final roster = _attackingTeam == AttackingTeam.home
        ? homePlayers
        : awayPlayers;
    return roster.where((p) => !p.isGoalkeeper).toList();
  }

  /// Current defending team's goalkeepers.
  List<Player> get defendingKeepers {
    final roster = _attackingTeam == AttackingTeam.home
        ? awayPlayers
        : homePlayers;
    return roster.where((p) => p.isGoalkeeper).toList();
  }

  /// All players from the defending team (for GK substitution).
  List<Player> get defendingRoster {
    return _attackingTeam == AttackingTeam.home
        ? awayPlayers
        : homePlayers;
  }

  int get homeGoals => _events
      .whereType<EventShot>()
      .where((e) => homePlayers.any((p) => p.id == e.shooterId) && e.isGoal)
      .length;
  int get awayGoals => _events
      .whereType<EventShot>()
      .where((e) => awayPlayers.any((p) => p.id == e.shooterId) && e.isGoal)
      .length;

  /// Whether all required fields are filled for a save.
  bool get canConfirm =>
      _courtTap != null &&
      _goalZone != null &&
      _result != null &&
      _selectedShooter != null;

  /// Shot dots for the court overlay.
  List<CourtDot> get courtDots => _events
      .whereType<EventShot>()
      .map((e) {
        final isHomeShot = homePlayers.any((p) => p.id == e.shooterId);
        final color = e.isGoal
            ? (isHomeShot ? const Color(0xFF00E5FF) : const Color(0xFFF59E0B))
            : const Color(0xFFEF4444);
        return CourtDot(x: e.originX, y: e.originY, color: color, radius: 4);
      }).toList();

  // ── Actions ──────────────────────────────────────────────

  /// Toggle which team is attacking.
  void setAttackingTeam(AttackingTeam team) {
    if (_attackingTeam == team) return;
    _attackingTeam = team;
    _selectedShooter = null; // Reset shooter when switching teams

    // Auto-select keeper from the new defending team.
    // If Home is attacking -> Away is defending -> use _lastAwayKeeper
    _selectedKeeper = _attackingTeam == AttackingTeam.home
        ? _lastAwayKeeper
        : _lastHomeKeeper;

    notifyListeners();
  }

  void setCourtTap(double x, double y) {
    _courtTap = Offset(x, y);
    notifyListeners();
  }

  void setGoalZone(int col, int row) {
    _goalZone = (col: col, row: row);
    notifyListeners();
  }

  void setShotType(String type) {
    _shotType = type;
    notifyListeners();
  }

  void setResult(String result) {
    _result = result;
    notifyListeners();
  }

  void selectShooter(Player player) {
    _selectedShooter = player;
    notifyListeners();
  }

  void selectKeeper(Player player) {
    _selectedKeeper = player;
    
    // Update persistent choice
    if (homePlayers.contains(player)) {
      _lastHomeKeeper = player;
    } else {
      _lastAwayKeeper = player;
    }
    
    notifyListeners();
  }

  void selectKeeperById(String playerId) {
    final allPlayers = [...homePlayers, ...awayPlayers];
    final p = allPlayers.where((p) => p.id == playerId).firstOrNull;
    if (p != null) selectKeeper(p);
  }

  void setHalf(int half) {
    _currentHalf = half;
    notifyListeners();
  }

  void updateClock(int seconds) {
    _elapsedSeconds = seconds;
  }

  /// Confirm current shot entry → creates an [EventShot] and resets inputs.
  MatchEvent? confirmShot() {
    if (!canConfirm) return null;

    final shot = EventShot(
      id: const Uuid().v4(),
      matchId: matchId,
      teamId: _selectedShooter!.teamId,
      shooterId: _selectedShooter!.id,
      goalkeeperId: _selectedKeeper?.id,
      originX: _courtTap!.dx,
      originY: _courtTap!.dy,
      targetCol: _goalZone!.col,
      targetRow: _goalZone!.row,
      result: _result!,
      shotType: _shotType,
      gameTimeSec: _elapsedSeconds,
      half: _currentHalf,
      isFastBreak: _shotType == ShotType.fastBreak ||
          _shotType == ShotType.counter,
      createdAt: DateTime.now(),
    );

    _events.add(shot);
    _resetInputs();

    // After a goal → the other team gets the ball
    if (shot.isGoal) {
      _autoSwitchAttack();
    }

    notifyListeners();
    return shot;
  }
  
  void addTurnover(TurnoverType type, String teamId, {Player? player}) {
    final t = EventTurnover(
      id: const Uuid().v4(),
      matchId: matchId,
      teamId: teamId,
      playerId: player?.id,
      type: type,
      gameTimeSec: _elapsedSeconds,
      half: _currentHalf,
      courtX: 0,
      courtY: 0,
    );
    _events.add(t);

    // After turnover → other team gets the ball
    _autoSwitchAttack();

    notifyListeners();
  }
  
  void addSuspension(SuspensionType type, String teamId, int duration, {Player? player}) {
    final s = EventSuspension(
      id: const Uuid().v4(),
      matchId: matchId,
      teamId: teamId,
      playerId: player?.id,
      type: type,
      gameTimeSec: _elapsedSeconds,
      half: _currentHalf,
      durationSec: duration,
    );
    _events.add(s);
    notifyListeners();
  }

  /// Undo last event.
  MatchEvent? undoLast() {
    if (_events.isEmpty) return null;
    final removed = _events.removeLast();
    notifyListeners();
    return removed;
  }

  /// Auto-switch attacking team (e.g. after goal or turnover).
  void _autoSwitchAttack() {
    _attackingTeam = _attackingTeam == AttackingTeam.home
        ? AttackingTeam.away
        : AttackingTeam.home;
    _selectedShooter = null;

    // Auto-select keeper from the new defending team
    _selectedKeeper = _attackingTeam == AttackingTeam.home
        ? _lastAwayKeeper
        : _lastHomeKeeper;
  }

  /// Reset current input fields (not the event log).
  void _resetInputs() {
    _courtTap = null;
    _goalZone = null;
    _shotType = null;
    _result = null;
    // Keep shooter & keeper selected for speed.
  }

  void resetAll() {
    _resetInputs();
    _selectedShooter = null;
    notifyListeners();
  }
}

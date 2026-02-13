import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';
import 'package:drift/drift.dart' as drift;
import '../database/database.dart' as db;
import '../models/models.dart';
import '../providers/database_provider.dart';
import '../providers/match_engine_state.dart';
import '../widgets/widgets.dart';

/// The live match tracking screen — the core "Match Engine".
///
/// Layout adapts to screen size:
/// - **Wide (desktop/tablet landscape)**: court + goal grid side-by-side.
/// - **Narrow (phone)**: court above, goal grid below.
class MatchEngineScreen extends StatefulWidget {
  final String matchId;
  final List<Player> homePlayers;
  final List<Player> awayPlayers;
  final String homeTeamName;
  final String awayTeamName;
  final String? homeTeamId;
  final String? awayTeamId;

  const MatchEngineScreen({
    super.key,
    required this.matchId,
    required this.homePlayers,
    required this.awayPlayers,
    required this.homeTeamName,
    required this.awayTeamName,
    this.homeTeamId,
    this.awayTeamId,
  });

  @override
  State<MatchEngineScreen> createState() => _MatchEngineScreenState();
}

class _MatchEngineScreenState extends State<MatchEngineScreen> {
  late final MatchEngineState _state;

  @override
  void initState() {
    super.initState();
    _state = MatchEngineState(
      matchId: widget.matchId,
      homePlayers: widget.homePlayers,
      awayPlayers: widget.awayPlayers,
    );
    _state.addListener(_onStateChanged);
  }

  void _onStateChanged() => setState(() {});

  @override
  void dispose() {
    _state.removeListener(_onStateChanged);
    _state.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(context),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final isWide = constraints.maxWidth > 900;
            return isWide ? _buildWideLayout() : _buildNarrowLayout();
          },
        ),
      ),
    );
  }

  PreferredSizeWidget _buildAppBar(BuildContext context) {
    return AppBar(
      title: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            widget.homeTeamName,
            style: const TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: 16,
              color: Color(0xFF00E5FF),
            ),
          ),
          const SizedBox(width: 12),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.06),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: Colors.white.withValues(alpha: 0.15),
              ),
            ),
            child: Text(
              '${_state.homeGoals} : ${_state.awayGoals}',
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w800,
                color: Colors.white,
                letterSpacing: 2,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Text(
            widget.awayTeamName,
            style: const TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: 16,
              color: Color(0xFFF59E0B),
            ),
          ),
        ],
      ),
      actions: [
        // Half indicator
        TextButton(
          onPressed: () {
            _state.setHalf(_state.currentHalf == 1 ? 2 : 1);
          },
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              color: Colors.white.withValues(alpha: 0.06),
            ),
            child: Text(
              'HZ ${_state.currentHalf}',
              style: TextStyle(
                color: Colors.white.withValues(alpha: 0.7),
                fontWeight: FontWeight.w600,
                fontSize: 13,
              ),
            ),
          ),
        ),
        const SizedBox(width: 8),
        IconButton(
          icon: const Icon(Icons.stop_circle_outlined, color: Color(0xFFEF4444)),
          tooltip: 'Spiel beenden',
          onPressed: _finishMatch,
        ),
        const SizedBox(width: 8),
      ],
    );
  }

  // ── Team toggle (Heim / Gast) ────────────────────────────
  Widget _buildTeamToggle() {
    final isHome = _state.attackingTeam == AttackingTeam.home;
    return Container(
      padding: const EdgeInsets.all(3),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: Colors.white.withValues(alpha: 0.04),
      ),
      child: Row(
        children: [
          Expanded(
            child: GestureDetector(
              onTap: () => _state.setAttackingTeam(AttackingTeam.home),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                padding: const EdgeInsets.symmetric(vertical: 8),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: isHome
                      ? const Color(0xFF00E5FF).withValues(alpha: 0.15)
                      : Colors.transparent,
                  border: Border.all(
                    color: isHome
                        ? const Color(0xFF00E5FF).withValues(alpha: 0.5)
                        : Colors.transparent,
                  ),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'HEIM',
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 1.5,
                        color: isHome
                            ? const Color(0xFF00E5FF)
                            : Colors.white.withValues(alpha: 0.35),
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      widget.homeTeamName,
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: isHome ? FontWeight.w600 : FontWeight.w400,
                        color: isHome
                            ? Colors.white
                            : Colors.white.withValues(alpha: 0.5),
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(width: 4),
          Expanded(
            child: GestureDetector(
              onTap: () => _state.setAttackingTeam(AttackingTeam.away),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                padding: const EdgeInsets.symmetric(vertical: 8),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: !isHome
                      ? const Color(0xFFF59E0B).withValues(alpha: 0.15)
                      : Colors.transparent,
                  border: Border.all(
                    color: !isHome
                        ? const Color(0xFFF59E0B).withValues(alpha: 0.5)
                        : Colors.transparent,
                  ),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'GAST',
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 1.5,
                        color: !isHome
                            ? const Color(0xFFF59E0B)
                            : Colors.white.withValues(alpha: 0.35),
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      widget.awayTeamName,
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: !isHome ? FontWeight.w600 : FontWeight.w400,
                        color: !isHome
                            ? Colors.white
                            : Colors.white.withValues(alpha: 0.5),
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ── Goalkeeper selector ──────────────────────────────────
  Widget _buildKeeperSelector() {
    final allDefenders = _state.defendingRoster;
    final currentKeeper = _state.selectedKeeper;
    final defendingTeamName = _state.attackingTeam == AttackingTeam.home
        ? widget.awayTeamName
        : widget.homeTeamName;
    final defendingColor = _state.attackingTeam == AttackingTeam.home
        ? const Color(0xFFF59E0B)
        : const Color(0xFF00E5FF);

    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: const Color(0xFF161B22),
        border: Border.all(color: defendingColor.withValues(alpha: 0.15)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              Container(
                width: 3,
                height: 14,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(2),
                  color: defendingColor,
                ),
              ),
              const SizedBox(width: 6),
              Text(
                'TORWART',
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 1.5,
                  color: Colors.white.withValues(alpha: 0.35),
                ),
              ),
              const SizedBox(width: 6),
              Text(
                defendingTeamName,
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w600,
                  color: defendingColor.withValues(alpha: 0.8),
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Wrap(
            spacing: 4,
            runSpacing: 4,
            children: allDefenders.map((player) {
              final isSelected = currentKeeper?.id == player.id;
              final isGK = player.isGoalkeeper;
              return GestureDetector(
                onTap: () => _state.selectKeeper(player),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 150),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 5,
                  ),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    color: isSelected
                        ? const Color(0xFFEF4444).withValues(alpha: 0.15)
                        : Colors.transparent,
                    border: Border.all(
                      color: isSelected
                          ? const Color(0xFFEF4444)
                          : isGK
                              ? Colors.white.withValues(alpha: 0.15)
                              : Colors.white.withValues(alpha: 0.06),
                      width: isSelected ? 1.5 : 1,
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        '#${player.jerseyNo ?? '-'}',
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          color: isSelected
                              ? const Color(0xFFEF4444)
                              : Colors.white.withValues(alpha: 0.5),
                        ),
                      ),
                      const SizedBox(width: 4),
                      Text(
                        player.lastName,
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight:
                              isSelected ? FontWeight.w600 : FontWeight.w400,
                          color: isSelected
                              ? Colors.white
                              : Colors.white.withValues(alpha: 0.6),
                        ),
                      ),
                      if (isGK) ...[
                        const SizedBox(width: 4),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 4,
                            vertical: 1,
                          ),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(4),
                            color: Colors.white.withValues(alpha: 0.08),
                          ),
                          child: Text(
                            'TW',
                            style: TextStyle(
                              fontSize: 8,
                              fontWeight: FontWeight.w700,
                              color: Colors.white.withValues(alpha: 0.4),
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  // ── Wide layout (desktop / tablet landscape) ─────────────
  Widget _buildWideLayout() {
    return Row(
      children: [
        // Left panel: team toggle + player list
        SizedBox(
          width: 200,
          child: _buildPlayerSidebar(),
        ),
        // Centre: court map
        Expanded(
          flex: 3,
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              children: [
                _buildEntryProgress(),
                const SizedBox(height: 8),
                Expanded(
                  child: InteractiveCourt(
                    onCourtTap: _onCourtTapped,
                    dots: _state.courtDots,
                    lastTapMetres: _state.courtTap,
                    homeTeamName: widget.homeTeamName,
                    awayTeamName: widget.awayTeamName,
                    attackingTeam: _state.attackingTeam,
                    currentHalf: _state.currentHalf,
                  ),
                ),
                const SizedBox(height: 12),
                QuickActionBar(
                  selectedShotType: _state.shotType,
                  selectedResult: _state.result,
                  onShotTypeSelected: _state.setShotType,
                  onResultSelected: _state.setResult,
                  canConfirm: _state.canConfirm,
                  onConfirm: _onConfirm,
                  onUndo: _state.events.isNotEmpty ? _onUndo : null,
                ),
                const SizedBox(height: 12),
                _buildAdvancedActions(),
              ],
            ),
          ),
        ),
        // Right panel: goal grid + GK selector + event feed
        SizedBox(
          width: 280,
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              children: [
                GoalTargetGrid(
                  onZoneSelected: _state.setGoalZone,
                  selectedZone: _state.goalZone,
                  defendingTeamName: _state.attackingTeam == AttackingTeam.home
                      ? widget.awayTeamName
                      : widget.homeTeamName,
                  teamColor: _state.attackingTeam == AttackingTeam.home
                      ? const Color(0xFFF59E0B)
                      : const Color(0xFF00E5FF),
                ),
                const SizedBox(height: 8),
                _buildKeeperSelector(),
                const SizedBox(height: 8),
                Expanded(child: _buildEventFeed()),
              ],
            ),
          ),
        ),
      ],
    );
  }

  // ── Narrow layout (phone / portrait) ─────────────────────
  Widget _buildNarrowLayout() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(12),
      child: Column(
        children: [
          // Team toggle
          _buildTeamToggle(),
          const SizedBox(height: 8),

          _buildEntryProgress(),
          const SizedBox(height: 8),

          // Player selector (horizontal)
          SizedBox(
            height: 50,
            child: _buildPlayerChips(),
          ),
          const SizedBox(height: 8),

          // Court map
          SizedBox(
            height: 220,
            child: InteractiveCourt(
              onCourtTap: _onCourtTapped,
              dots: _state.courtDots,
              lastTapMetres: _state.courtTap,
              homeTeamName: widget.homeTeamName,
              awayTeamName: widget.awayTeamName,
              attackingTeam: _state.attackingTeam,
              currentHalf: _state.currentHalf,
            ),
          ),
          const SizedBox(height: 10),

          // Goal grid
          SizedBox(
            height: 250,
            child: GoalTargetGrid(
              onZoneSelected: _state.setGoalZone,
              selectedZone: _state.goalZone,
              defendingTeamName: _state.attackingTeam == AttackingTeam.home
                  ? widget.awayTeamName
                  : widget.homeTeamName,
              teamColor: _state.attackingTeam == AttackingTeam.home
                  ? const Color(0xFFF59E0B)
                  : const Color(0xFF00E5FF),
            ),
          ),
          const SizedBox(height: 8),

          // GK selector
          _buildKeeperSelector(),
          const SizedBox(height: 8),

          // Quick actions
          QuickActionBar(
            selectedShotType: _state.shotType,
            selectedResult: _state.result,
            onShotTypeSelected: _state.setShotType,
            onResultSelected: _state.setResult,
            canConfirm: _state.canConfirm,
            onConfirm: _onConfirm,
            onUndo: _state.events.isNotEmpty ? _onUndo : null,
          ),
          const SizedBox(height: 10),
          
          // Advanced Actions
          _buildAdvancedActions(),
          const SizedBox(height: 10),

          // Recent events
          SizedBox(
            height: 200,
            child: _buildEventFeed(),
          ),
        ],
      ),
    );
  }

  // ── Entry progress indicator ─────────────────────────────
  Widget _buildEntryProgress() {
    final teamColor = _state.attackingTeam == AttackingTeam.home
        ? const Color(0xFF00E5FF)
        : const Color(0xFFF59E0B);

    final steps = [
      ('Spieler', _state.selectedShooter != null),
      ('Position', _state.courtTap != null),
      ('Ziel', _state.goalZone != null),
      ('Ergebnis', _state.result != null),
    ];

    return Row(
      children: steps.asMap().entries.map((entry) {
        final i = entry.key;
        final (label, done) = entry.value;
        return Expanded(
          child: Row(
            children: [
              if (i > 0)
                Expanded(
                  child: Container(
                    height: 2,
                    color: done
                        ? teamColor
                        : Colors.white.withValues(alpha: 0.1),
                  ),
                ),
              Container(
                width: 24,
                height: 24,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: done
                      ? teamColor
                      : Colors.white.withValues(alpha: 0.08),
                  border: Border.all(
                    color: done
                        ? teamColor
                        : Colors.white.withValues(alpha: 0.2),
                  ),
                ),
                child: Center(
                  child: done
                      ? const Icon(Icons.check, size: 14, color: Color(0xFF0D1117))
                      : Text(
                          '${i + 1}',
                          style: TextStyle(
                            fontSize: 11,
                            color: Colors.white.withValues(alpha: 0.4),
                          ),
                        ),
                ),
              ),
              const SizedBox(width: 4),
              Text(
                label,
                style: TextStyle(
                  fontSize: 11,
                  color: done
                      ? teamColor
                      : Colors.white.withValues(alpha: 0.35),
                  fontWeight: done ? FontWeight.w600 : FontWeight.w400,
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }

  // ── Player sidebar (wide layout) ─────────────────────────
  Widget _buildPlayerSidebar() {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF161B22),
        border: Border(
          right: BorderSide(color: Colors.white.withValues(alpha: 0.06)),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Team toggle at top of sidebar
          Padding(
            padding: const EdgeInsets.all(8),
            child: _buildTeamToggle(),
          ),
          const Divider(height: 1, color: Color(0xFF21262D)),

          // Section label
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 8, 12, 4),
            child: Text(
              'SPIELER',
              style: TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.w700,
                letterSpacing: 1.5,
                color: Colors.white.withValues(alpha: 0.35),
              ),
            ),
          ),

          // Player list (dynamic based on attacking team)
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              children: [
                ..._state.attackingRoster.map((p) => _playerTile(p)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _playerTile(Player player) {
    final isSelected = _state.selectedShooter?.id == player.id;
    final teamColor = _state.attackingTeam == AttackingTeam.home
        ? const Color(0xFF00E5FF)
        : const Color(0xFFF59E0B);

    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: InkWell(
        onTap: () => _state.selectShooter(player),
        borderRadius: BorderRadius.circular(8),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            color: isSelected
                ? teamColor.withValues(alpha: 0.12)
                : Colors.transparent,
            border: Border.all(
              color: isSelected
                  ? teamColor.withValues(alpha: 0.4)
                  : Colors.transparent,
            ),
          ),
          child: Row(
            children: [
              Container(
                width: 28,
                height: 28,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: isSelected
                      ? teamColor.withValues(alpha: 0.2)
                      : Colors.white.withValues(alpha: 0.06),
                ),
                child: Center(
                  child: Text(
                    '${player.jerseyNo ?? '-'}',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: isSelected
                          ? teamColor
                          : Colors.white.withValues(alpha: 0.5),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  player.lastName,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                    color: isSelected
                        ? Colors.white
                        : Colors.white.withValues(alpha: 0.7),
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ── Player chips (narrow layout) ─────────────────────────
  Widget _buildPlayerChips() {
    final players = _state.attackingRoster;
    final teamColor = _state.attackingTeam == AttackingTeam.home
        ? const Color(0xFF00E5FF)
        : const Color(0xFFF59E0B);

    return ListView.builder(
      scrollDirection: Axis.horizontal,
      itemCount: players.length,
      itemBuilder: (context, index) {
        final player = players[index];
        final isSelected = _state.selectedShooter?.id == player.id;
        return Padding(
          padding: const EdgeInsets.only(right: 6),
          child: GestureDetector(
            onTap: () => _state.selectShooter(player),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 150),
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                color: isSelected
                    ? teamColor.withValues(alpha: 0.15)
                    : const Color(0xFF161B22),
                border: Border.all(
                  color: isSelected
                      ? teamColor
                      : Colors.white.withValues(alpha: 0.08),
                ),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    '#${player.jerseyNo ?? '-'}',
                    style: TextStyle(
                      fontWeight: FontWeight.w800,
                      fontSize: 14,
                      color: isSelected
                          ? teamColor
                          : Colors.white.withValues(alpha: 0.5),
                    ),
                  ),
                  const SizedBox(width: 6),
                  Text(
                    player.lastName,
                    style: TextStyle(
                      fontSize: 13,
                      color: isSelected
                          ? Colors.white
                          : Colors.white.withValues(alpha: 0.6),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  // ── Event feed ───────────────────────────────────────────
  Widget _buildEventFeed() {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF161B22),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white.withValues(alpha: 0.06)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 10, 12, 6),
            child: Row(
              children: [
                Text(
                  'EREIGNISSE',
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 1.5,
                    color: Colors.white.withValues(alpha: 0.35),
                  ),
                ),
                const Spacer(),
                Text(
                  '${_state.events.length}',
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.white.withValues(alpha: 0.3),
                  ),
                ),
              ],
            ),
          ),
          const Divider(height: 1, color: Color(0xFF21262D)),
          Expanded(
            child: _state.events.isEmpty
                ? Center(
                    child: Text(
                      'Noch keine Würfe erfasst',
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.white.withValues(alpha: 0.25),
                      ),
                    ),
                  )
                : ListView.builder(
                    reverse: true,
                    padding: const EdgeInsets.symmetric(vertical: 4),
                    itemCount: _state.events.length,
                    itemBuilder: (context, index) {
                      final event = _state.events[
                          _state.events.length - 1 - index];
                      return _eventTile(event);
                    },
                  ),
          ),
        ],
      ),
    );
  }

  Widget _eventTile(MatchEvent event) {
    if (event is EventShot) return _shotTile(event);
    if (event is EventTurnover) return _turnoverTile(event);
    if (event is EventSuspension) return _suspensionTile(event);
    return const SizedBox.shrink();
  }

  Widget _shotTile(EventShot event) {
    final allPlayers = [...widget.homePlayers, ...widget.awayPlayers];
    final shooter = allPlayers
        .where((p) => p.id == event.shooterId)
        .firstOrNull;
    final keeper = allPlayers
        .where((p) => p.id == event.goalkeeperId)
        .firstOrNull;

    final isHomeShot = widget.homePlayers.any((p) => p.id == event.shooterId);
    final teamColor = isHomeShot
        ? const Color(0xFF00E5FF)
        : const Color(0xFFF59E0B);

    final resultColor = event.isGoal
        ? const Color(0xFF10B981)
        : const Color(0xFFEF4444);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      child: Row(
        children: [
          // Team colour indicator
          Container(
            width: 3,
            height: 24,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(2),
              color: teamColor,
            ),
          ),
          const SizedBox(width: 6),
          // Result dot
          Container(
            width: 8,
            height: 8,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: resultColor,
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              '${shooter?.displayName ?? '?'} → ${ShotResult.label(event.result)}',
              style: const TextStyle(fontSize: 12),
              overflow: TextOverflow.ellipsis,
            ),
          ),
          if (keeper != null)
            Text(
              'vs ${keeper.displayName}',
              style: TextStyle(
                fontSize: 10,
                color: Colors.white.withValues(alpha: 0.3),
              ),
            ),
        ],
      ),
    );
  }

  Widget _turnoverTile(EventTurnover event) {
    final teamColor = event.teamId == 'home' || event.teamId == widget.homeTeamName // basic check, ideally use ID
        ? const Color(0xFF00E5FF)
        : const Color(0xFFF59E0B);
    
    // Find player if available
    final allPlayers = [...widget.homePlayers, ...widget.awayPlayers];
    final player = allPlayers.where((p) => p.id == event.playerId).firstOrNull;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      child: Row(
        children: [
          Container(
            width: 3,
            height: 24,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(2),
              color: teamColor,
            ),
          ),
          const SizedBox(width: 6),
          const Icon(Icons.sync_problem, size: 14, color: Color(0xFFEF4444)),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              '${player?.displayName ?? 'Team'} - ${event.type.label}',
              style: const TextStyle(fontSize: 12),
            ),
          ),
        ],
      ),
    );
  }

  Widget _suspensionTile(EventSuspension event) {
    final teamColor = event.teamId == 'home' || event.teamId == widget.homeTeamName
        ? const Color(0xFF00E5FF)
        : const Color(0xFFF59E0B);

    final allPlayers = [...widget.homePlayers, ...widget.awayPlayers];
    final player = allPlayers.where((p) => p.id == event.playerId).firstOrNull;
    
    Color cardColor;
    switch (event.type) {
      case SuspensionType.yellowCard: cardColor = const Color(0xFFFACC15); break;
      case SuspensionType.twoMinute: cardColor = Colors.white; break;
      case SuspensionType.redCard: cardColor = const Color(0xFFEF4444); break;
      case SuspensionType.blueCard: cardColor = const Color(0xFF3B82F6); break;
    }

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      child: Row(
        children: [
          Container(
            width: 3,
            height: 24,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(2),
              color: teamColor,
            ),
          ),
          const SizedBox(width: 6),
          Icon(Icons.style, size: 14, color: cardColor),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              '${player?.displayName ?? 'Bank'} (${event.type.label})',
              style: const TextStyle(fontSize: 12),
            ),
          ),
        ],
      ),
    );
  }

  // ── Court Tap → Shot Entry Popup ────────────────────────
  void _onCourtTapped(double x, double y) {
    _state.setCourtTap(x, y);

    // If a shooter is selected, open the shot entry popup
    if (_state.selectedShooter != null) {
      _showShotEntryPopup();
    }
  }

  void _showShotEntryPopup() {
    // Local copies for the popup state
    ({int col, int row})? popupZone = _state.goalZone;
    String? popupShotType = _state.shotType;
    String? popupResult = _state.result;

    final teamColor = _state.attackingTeam == AttackingTeam.home
        ? const Color(0xFF00E5FF)
        : const Color(0xFFF59E0B);
    final defendingName = _state.attackingTeam == AttackingTeam.home
        ? widget.awayTeamName
        : widget.homeTeamName;
    final defendingColor = _state.attackingTeam == AttackingTeam.home
        ? const Color(0xFFF59E0B)
        : const Color(0xFF00E5FF);

    showDialog(
      context: context,
      builder: (ctx) {
        return StatefulBuilder(
          builder: (ctx, setPopupState) {
            final canConfirmPopup = popupZone != null && popupResult != null;

            return Dialog(
              backgroundColor: const Color(0xFF161B22),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 420, maxHeight: 600),
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                  // Header
                  Row(
                    children: [
                      Icon(Icons.sports_handball, color: teamColor, size: 20),
                      const SizedBox(width: 8),
                      Text(
                        'Wurf von ${_state.selectedShooter?.displayName ?? "?"}',
                        style: TextStyle(
                          fontSize: 16, fontWeight: FontWeight.bold, color: teamColor,
                        ),
                      ),
                      const Spacer(),
                      IconButton(
                        icon: const Icon(Icons.close, size: 20),
                        onPressed: () => Navigator.pop(ctx),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),

                  // Goal Grid
                  Center(
                    child: SizedBox(
                      width: 300,
                      child: GoalTargetGrid(
                        onZoneSelected: (col, row) {
                          setPopupState(() => popupZone = (col: col, row: row));
                          _state.setGoalZone(col, row);
                        },
                        selectedZone: popupZone,
                        defendingTeamName: defendingName,
                        teamColor: defendingColor,
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),

                  // Shot Type
                  Text('WURFART', style: TextStyle(fontSize: 10, fontWeight: FontWeight.w700,
                    letterSpacing: 1.5, color: Colors.white.withValues(alpha: 0.35))),
                  const SizedBox(height: 6),
                  Wrap(
                    spacing: 6, runSpacing: 6,
                    children: ShotType.all.map((type) {
                      final selected = popupShotType == type;
                      return ChoiceChip(
                        label: Text(ShotType.label(type), style: const TextStyle(fontSize: 11)),
                        selected: selected,
                        selectedColor: teamColor.withValues(alpha: 0.3),
                        onSelected: (_) {
                          setPopupState(() => popupShotType = selected ? null : type);
                          _state.setShotType(type);
                        },
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 12),

                  // Result
                  Text('ERGEBNIS', style: TextStyle(fontSize: 10, fontWeight: FontWeight.w700,
                    letterSpacing: 1.5, color: Colors.white.withValues(alpha: 0.35))),
                  const SizedBox(height: 6),
                  Wrap(
                    spacing: 6, runSpacing: 6,
                    children: ShotResult.all.map((r) {
                      final selected = popupResult == r;
                      final isGoal = r == ShotResult.goal;
                      return ChoiceChip(
                        label: Text(ShotResult.label(r), style: TextStyle(
                          fontSize: 11,
                          fontWeight: isGoal ? FontWeight.bold : FontWeight.normal,
                        )),
                        selected: selected,
                        selectedColor: isGoal
                            ? const Color(0xFF10B981).withValues(alpha: 0.3)
                            : const Color(0xFFEF4444).withValues(alpha: 0.3),
                        onSelected: (_) {
                          setPopupState(() => popupResult = selected ? null : r);
                          _state.setResult(r);
                        },
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 16),

                  // Confirm
                  SizedBox(
                    height: 48,
                    child: FilledButton(
                      onPressed: canConfirmPopup ? () {
                        Navigator.pop(ctx);
                        _onConfirm();
                      } : null,
                      style: FilledButton.styleFrom(
                        backgroundColor: const Color(0xFF10B981),
                        disabledBackgroundColor: Colors.white.withValues(alpha: 0.05),
                      ),
                      child: Text(
                        canConfirmPopup ? (popupResult == ShotResult.goal ? '⚽ TOR!' : 'BESTÄTIGEN') : 'Ziel & Ergebnis wählen',
                        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                      ),
                    ),
                  ),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }

  // ── Actions ──────────────────────────────────────────────
  void _onConfirm() {
    final event = _state.confirmShot();
    if (event != null && event is EventShot) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            event.isGoal ? '⚽ Tor!' : ShotResult.label(event.result),
          ),
          backgroundColor: event.isGoal
              ? const Color(0xFF10B981)
              : const Color(0xFF161B22),
          duration: const Duration(seconds: 1),
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
        ),
      );
    }
  }

  void _onUndo() {
    final removed = _state.undoLast();
    if (removed != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('Letztes Ereignis entfernt'),
          backgroundColor: const Color(0xFFF59E0B),
          duration: const Duration(seconds: 1),
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
        ),
      );
    }
  }

  void _showTurnoverDialog() {
    showDialog(
      context: context,
      builder: (context) => SimpleDialog(
        title: const Text('Ballverlust'),
        children: TurnoverType.values.map((type) {
          return SimpleDialogOption(
            onPressed: () {
              Navigator.pop(context);
              _selectPlayerForEvent((player) {
                 final teamId = player?.teamId ??
                  (_state.attackingTeam == AttackingTeam.home
                      ? 'home' // Fallback
                      : 'away');
                 _state.addTurnover(type, teamId, player: player);
              }, _state.attackingRoster);
            },
            child: Text(type.label),
          );
        }).toList(),
      ),
    );
  }
  
  void _showSuspensionDialog() {
     showDialog(
      context: context,
      builder: (context) => SimpleDialog(
        title: const Text('Strafe'),
        children: SuspensionType.values.map((type) {
          return SimpleDialogOption(
            onPressed: () {
              Navigator.pop(context);
              final duration = type == SuspensionType.twoMinute ? 120 : 0;
              _showTeamPlayerPicker(
                title: '${type.label} — Spieler wählen',
                onSelect: (player) {
                  final teamId = player?.teamId ?? 'unknown';
                  _state.addSuspension(type, teamId, duration, player: player);
                },
              );
            },
            child: Text(type.label),
          );
        }).toList(),
      ),
    );   
  }

  /// Shows a player picker dialog with players divided by team.
  void _showTeamPlayerPicker({
    required String title,
    required Function(Player?) onSelect,
  }) {
    showDialog(
      context: context,
      builder: (ctx) {
        return Dialog(
          backgroundColor: const Color(0xFF161B22),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 360, maxHeight: 500),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                  child: Text(title, style: Theme.of(ctx).textTheme.titleMedium),
                ),
                // Unknown option
                ListTile(
                  leading: const Icon(Icons.groups),
                  title: const Text('Mannschaft / Unbekannt'),
                  dense: true,
                  onTap: () { Navigator.pop(ctx); onSelect(null); },
                ),
                const Divider(height: 1),
                // Teams
                Flexible(
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Home
                        Padding(
                          padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
                          child: Text(
                            widget.homeTeamName,
                            style: const TextStyle(
                              fontSize: 12, fontWeight: FontWeight.bold,
                              color: Color(0xFF00E5FF),
                            ),
                          ),
                        ),
                        ...widget.homePlayers.map((p) => ListTile(
                          dense: true,
                          leading: CircleAvatar(
                            radius: 14,
                            backgroundColor: const Color(0xFF00E5FF).withValues(alpha: 0.2),
                            child: Text('${p.jerseyNo ?? '-'}', style: const TextStyle(fontSize: 11, color: Color(0xFF00E5FF))),
                          ),
                          title: Text(p.lastName),
                          onTap: () { Navigator.pop(ctx); onSelect(p); },
                        )),
                        const Divider(height: 1),
                        // Away
                        Padding(
                          padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
                          child: Text(
                            widget.awayTeamName,
                            style: const TextStyle(
                              fontSize: 12, fontWeight: FontWeight.bold,
                              color: Color(0xFFF59E0B),
                            ),
                          ),
                        ),
                        ...widget.awayPlayers.map((p) => ListTile(
                          dense: true,
                          leading: CircleAvatar(
                            radius: 14,
                            backgroundColor: const Color(0xFFF59E0B).withValues(alpha: 0.2),
                            child: Text('${p.jerseyNo ?? '-'}', style: const TextStyle(fontSize: 11, color: Color(0xFFF59E0B))),
                          ),
                          title: Text(p.lastName),
                          onTap: () { Navigator.pop(ctx); onSelect(p); },
                        )),
                        const SizedBox(height: 8),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _selectPlayerForEvent(Function(Player?) onSelect, List<Player> roster) {
    showModalBottomSheet(
      context: context,
      builder: (context) {
        return Container(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('Spieler auswählen', style: Theme.of(context).textTheme.titleMedium),
              const SizedBox(height: 16),
              Expanded(
                child: ListView.builder(
                  shrinkWrap: true,
                  itemCount: roster.length + 1, // +1 for "Team / Unknown"
                  itemBuilder: (context, index) {
                    if (index == 0) {
                      return ListTile(
                        leading: const Icon(Icons.groups),
                        title: const Text('Mannschaft / Unbekannt'),
                        onTap: () {
                          Navigator.pop(context);
                          onSelect(null);
                        },
                      );
                    }
                    final player = roster[index - 1];
                    return ListTile(
                      leading: CircleAvatar(child: Text('${player.jerseyNo ?? '-'}')),
                      title: Text(player.lastName),
                      onTap: () {
                        Navigator.pop(context);
                        onSelect(player);
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildAdvancedActions() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      child: Row(
        children: [
           Expanded(
             child: OutlinedButton.icon(
               onPressed: _showTurnoverDialog,
               icon: const Icon(Icons.sync_problem, size: 16, color: Color(0xFFEF4444)),
               label: const Text('Ballverlust', style: TextStyle(fontSize: 12, color: Colors.white)),
               style: OutlinedButton.styleFrom(
                 side: BorderSide(color: Colors.white.withValues(alpha: 0.1)),
                 padding: const EdgeInsets.symmetric(vertical: 12),
               ),
             ),
           ),
           const SizedBox(width: 8),
           Expanded(
             child: OutlinedButton.icon(
               onPressed: _showSuspensionDialog,
               icon: const Icon(Icons.style, size: 16, color: Color(0xFFFACC15)),
               label: const Text('Strafe', style: TextStyle(fontSize: 12, color: Colors.white)),
               style: OutlinedButton.styleFrom(
                 side: BorderSide(color: Colors.white.withValues(alpha: 0.1)),
                 padding: const EdgeInsets.symmetric(vertical: 12),
               ),
             ),
           ),
        ],
      ),
    );
  }

  Future<void> _finishMatch() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Spiel beenden?'),
        content: const Text(
            'Das Spiel wird gespeichert und kann im Verlauf angesehen werden.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Abbrechen'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Beenden & Speichern',
                style: TextStyle(color: Color(0xFF10B981))),
          ),
        ],
      ),
    );

    if (confirmed != true) return;
    if (!mounted) return;

    final database = DatabaseProvider.of(context);
    final now = DateTime.now();

    try {
      // 1. Resolve Teams
      var hId = widget.homeTeamId;
      if (hId == null) {
        hId = const Uuid().v4();
        await database.teamDao.insertTeam(db.TeamsCompanion(
          id: drift.Value(hId),
          name: drift.Value(widget.homeTeamName),
          updatedAt: drift.Value(now),
        ));
      }

      var aId = widget.awayTeamId;
      if (aId == null) {
        aId = const Uuid().v4();
        await database.teamDao.insertTeam(db.TeamsCompanion(
          id: drift.Value(aId),
          name: drift.Value(widget.awayTeamName),
          updatedAt: drift.Value(now),
        ));
      }

      // 2. Ensure Players
      Future<void> ensurePlayers(List<Player> roster, String tId) async {
        final existing = await database.playerDao.getPlayersByTeam(tId);
        final existingIds = existing.map((p) => p.id).toSet();

        final toInsert = <db.PlayersCompanion>[];
        for (final p in roster) {
          if (!existingIds.contains(p.id)) {
            toInsert.add(db.PlayersCompanion(
              id: drift.Value(p.id),
              teamId: drift.Value(tId),
              firstName: drift.Value(p.firstName),
              lastName: drift.Value(p.lastName),
              jerseyNo: drift.Value(p.jerseyNo),
              position: drift.Value(p.position),
              createdAt: drift.Value(now),
              updatedAt: drift.Value(now),
            ));
          }
        }
        if (toInsert.isNotEmpty) {
          await database.playerDao.insertPlayers(toInsert);
        }
      }

      await ensurePlayers(widget.homePlayers, hId);
      await ensurePlayers(widget.awayPlayers, aId);

      // 3. Match
      await database.matchDao.insertMatch(db.MatchesCompanion(
        id: drift.Value(widget.matchId),
        homeTeamId: drift.Value(hId),
        awayTeamId: drift.Value(aId),
        matchDate: drift.Value(now),
        homeScore: drift.Value(_state.homeGoals),
        awayScore: drift.Value(_state.awayGoals),
        status: const drift.Value('finished'),
        venue: const drift.Value('Home Arena'),
        createdAt: drift.Value(now),
      ));

      // 4. Events
      final eventCompanions = <db.EventsCompanion>[];
      
      for (final e in _state.events) {
         String eTeamId = e.teamId;
         
         // Extract player ID safely
         String? pId;
         if (e is EventShot) {
           pId = e.shooterId;
         } else if (e is EventTurnover) {
           pId = e.playerId;
         } else if (e is EventSuspension) {
           pId = e.playerId;
         }

         // Resolve empty team IDs from manual entry
         if (eTeamId.isEmpty || eTeamId == 'home' || eTeamId == 'away') {
            if (pId != null && widget.homePlayers.any((p) => p.id == pId)) {
              eTeamId = hId;
            } else if (pId != null && widget.awayPlayers.any((p) => p.id == pId)) {
              eTeamId = aId;
            }
         }

         eventCompanions.add(db.EventsCompanion(
           id: drift.Value(e.id),
           matchId: drift.Value(widget.matchId),
           teamId: drift.Value(eTeamId),
           eventType: drift.Value(e is EventShot ? 'shot' : e is EventTurnover ? 'turnover' : 'suspension'),
           playerId: drift.Value(pId),
           gameTimeSec: drift.Value(e.gameTimeSec),
           half: drift.Value(e.half),
           
           // Shot specific
           result: drift.Value(e is EventShot ? e.result : null),
           shotType: drift.Value(e is EventShot ? e.shotType : null),
           originX: drift.Value(e is EventShot ? e.originX : e is EventTurnover ? e.courtX : null),
           originY: drift.Value(e is EventShot ? e.originY : e is EventTurnover ? e.courtY : null),
           targetCol: drift.Value(e is EventShot ? e.targetCol : null),
           targetRow: drift.Value(e is EventShot ? e.targetRow : null),
           goalkeeperId: drift.Value(e is EventShot ? e.goalkeeperId : null),
           isFastBreak: drift.Value(e is EventShot ? e.isFastBreak : false),
           
           // Turnover/Suspension specific
           subType: drift.Value(
               e is EventTurnover ? e.type.name 
             : e is EventSuspension ? e.type.name 
             : null),
           durationSec: drift.Value(e is EventSuspension ? e.durationSec : null),
           
           createdAt: drift.Value(now),
         ));
      }

      await database.eventDao.insertEvents(eventCompanions);

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Spiel gespeichert!')),
        );
        Navigator.of(context).popUntil((route) => route.isFirst);
      }
    } catch (e) {
      debugPrint('Error saving match: $e');
      if (mounted) {
         ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Fehler beim Speichern: $e')),
        );
      }
    }
  }}

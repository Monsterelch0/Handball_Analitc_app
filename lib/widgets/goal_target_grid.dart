import 'package:flutter/material.dart';

/// 3×3 goal target grid.
///
/// Each cell represents a zone of the goal. On tap, the cell
/// highlights and [onZoneSelected] fires with (col, row).
///
/// Layout:
/// ```
///  ┌───┬───┬───┐
///  │0,0│1,0│2,0│  ← top
///  ├───┼───┼───┤
///  │0,1│1,1│2,1│  ← middle
///  ├───┼───┼───┤
///  │0,2│1,2│2,2│  ← bottom
///  └───┴───┴───┘
/// ```
class GoalTargetGrid extends StatelessWidget {
  /// Called with (col, row) when a zone is tapped.
  final void Function(int col, int row) onZoneSelected;

  /// Currently selected zone, if any.
  final ({int col, int row})? selectedZone;

  /// Name of the defending team whose goal this represents.
  final String defendingTeamName;

  /// Accent colour for this grid (defending team colour).
  final Color teamColor;

  const GoalTargetGrid({
    super.key,
    required this.onZoneSelected,
    this.selectedZone,
    this.defendingTeamName = 'Gegner',
    this.teamColor = const Color(0xFFEF4444),
  });

  static const _zoneLabels = [
    ['OL', 'OM', 'OR'], // top-left, top-mid, top-right
    ['ML', 'MM', 'MR'], // mid-left, mid-mid, mid-right
    ['UL', 'UM', 'UR'], // bottom-left, bottom-mid, bottom-right
  ];

  static const _zoneLongLabels = [
    ['Oben\nLinks', 'Oben\nMitte', 'Oben\nRechts'],
    ['Mitte\nLinks', 'Mitte\nMitte', 'Mitte\nRechts'],
    ['Unten\nLinks', 'Unten\nMitte', 'Unten\nRechts'],
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Header — "Tor von [Gegner]"
        Padding(
          padding: const EdgeInsets.only(bottom: 6),
          child: Row(
            children: [
              Container(
                width: 3,
                height: 14,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(2),
                  color: teamColor,
                ),
              ),
              const SizedBox(width: 6),
              Text(
                'Tor von $defendingTeamName',
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  color: teamColor.withValues(alpha: 0.8),
                  letterSpacing: 0.3,
                ),
              ),
            ],
          ),
        ),
        // Grid
        AspectRatio(
          aspectRatio: 3 / 2,
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: teamColor.withValues(alpha: 0.3),
                width: 2,
              ),
              color: const Color(0xFF161B22),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Column(
                children: List.generate(3, (row) {
                  return Expanded(
                    child: Row(
                      children: List.generate(3, (col) {
                        final isSelected = selectedZone != null &&
                            selectedZone!.col == col &&
                            selectedZone!.row == row;
                        return Expanded(
                          child: _GoalZoneCell(
                            col: col,
                            row: row,
                            label: _zoneLabels[row][col],
                            isSelected: isSelected,
                            teamColor: teamColor,
                            onTap: () => onZoneSelected(col, row),
                          ),
                        );
                      }),
                    ),
                  );
                }),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _GoalZoneCell extends StatefulWidget {
  final int col;
  final int row;
  final String label;
  final bool isSelected;
  final Color teamColor;
  final VoidCallback onTap;

  const _GoalZoneCell({
    required this.col,
    required this.row,
    required this.label,
    required this.isSelected,
    required this.teamColor,
    required this.onTap,
  });

  @override
  State<_GoalZoneCell> createState() => _GoalZoneCellState();
}

class _GoalZoneCellState extends State<_GoalZoneCell>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 150),
      vsync: this,
    );
    _scaleAnimation = Tween<double>(begin: 1.0, end: 0.92).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final accentColor = widget.teamColor;
    final baseColor = widget.isSelected
        ? accentColor
        : Colors.white.withValues(alpha: 0.05);

    return GestureDetector(
      onTapDown: (_) => _controller.forward(),
      onTapUp: (_) {
        _controller.reverse();
        widget.onTap();
      },
      onTapCancel: () => _controller.reverse(),
      child: ScaleTransition(
        scale: _scaleAnimation,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          decoration: BoxDecoration(
            color: widget.isSelected
                ? baseColor.withValues(alpha: 0.2)
                : baseColor,
            border: Border.all(
              color: widget.isSelected
                  ? accentColor
                  : Colors.white.withValues(alpha: 0.08),
              width: widget.isSelected ? 2 : 0.5,
            ),
          ),
          child: Center(
            child: Text(
              widget.label,
              style: TextStyle(
                color: widget.isSelected
                    ? accentColor
                    : Colors.white.withValues(alpha: 0.4),
                fontWeight:
                    widget.isSelected ? FontWeight.bold : FontWeight.w500,
                fontSize: 13,
                letterSpacing: 1,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

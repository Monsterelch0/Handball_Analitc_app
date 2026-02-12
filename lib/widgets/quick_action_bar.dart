import 'package:flutter/material.dart';
import '../models/constants.dart';

/// Quick-action bar for selecting shot type and result during live tracking.
class QuickActionBar extends StatelessWidget {
  final String? selectedShotType;
  final String? selectedResult;
  final void Function(String shotType) onShotTypeSelected;
  final void Function(String result) onResultSelected;
  final VoidCallback? onConfirm;
  final VoidCallback? onUndo;
  final bool canConfirm;

  const QuickActionBar({
    super.key,
    this.selectedShotType,
    this.selectedResult,
    required this.onShotTypeSelected,
    required this.onResultSelected,
    this.onConfirm,
    this.onUndo,
    this.canConfirm = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: const Color(0xFF161B22),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.06),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          // Shot type row
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: ShotType.all.map((type) {
              return _ActionChip(
                label: ShotType.label(type),
                isSelected: selectedShotType == type,
                onTap: () => onShotTypeSelected(type),
                color: const Color(0xFF6366F1),
              );
            }).toList(),
          ),

          const SizedBox(height: 10),

          // Result row
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: ShotResult.all.map((result) {
              return _ActionChip(
                label: ShotResult.label(result),
                isSelected: selectedResult == result,
                onTap: () => onResultSelected(result),
                color: result == ShotResult.goal
                    ? const Color(0xFF10B981)
                    : result == ShotResult.save
                        ? const Color(0xFFF59E0B)
                        : const Color(0xFFEF4444),
              );
            }).toList(),
          ),

          const SizedBox(height: 10),

          // Confirm / Undo row
          Row(
            children: [
              if (onUndo != null)
                _buildIconButton(
                  Icons.undo_rounded,
                  'Rückgängig',
                  onUndo!,
                  const Color(0xFFF59E0B),
                ),
              const Spacer(),
              AnimatedOpacity(
                opacity: canConfirm ? 1.0 : 0.3,
                duration: const Duration(milliseconds: 200),
                child: FilledButton.icon(
                  onPressed: canConfirm ? onConfirm : null,
                  icon: const Icon(Icons.check_rounded, size: 18),
                  label: const Text('Speichern'),
                  style: FilledButton.styleFrom(
                    backgroundColor: const Color(0xFF00E5FF),
                    foregroundColor: const Color(0xFF0D1117),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 12,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSectionLabel(BuildContext context, String text) {
    return Text(
      text,
      style: TextStyle(
        fontSize: 10,
        fontWeight: FontWeight.w700,
        letterSpacing: 1.5,
        color: Colors.white.withValues(alpha: 0.35),
      ),
    );
  }

  Widget _buildIconButton(
    IconData icon,
    String tooltip,
    VoidCallback onTap,
    Color color,
  ) {
    return Tooltip(
      message: tooltip,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8),
        child: Padding(
          padding: const EdgeInsets.all(8),
          child: Icon(icon, color: color, size: 20),
        ),
      ),
    );
  }
}

class _ActionChip extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;
  final Color color;

  const _ActionChip({
    required this.label,
    required this.isSelected,
    required this.onTap,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: isSelected ? color.withValues(alpha: 0.2) : Colors.transparent,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: isSelected ? color : Colors.white.withValues(alpha: 0.1),
            width: isSelected ? 1.5 : 1,
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: isSelected ? color : Colors.white.withValues(alpha: 0.6),
            fontSize: 12,
            fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
          ),
        ),
      ),
    );
  }
}

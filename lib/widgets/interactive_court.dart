import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../providers/match_engine_state.dart';

/// Interactive 40m × 20m handball court.
///
/// Renders court markings via [CustomPainter] and captures tap
/// coordinates converted from pixels → metres.
/// Uses [RepaintBoundary] to isolate repaints from parent.
class InteractiveCourt extends StatelessWidget {
  /// Called with (x, y) in metres when the user taps the court.
  final void Function(double x, double y) onCourtTap;

  /// Shot dots already recorded — rendered as overlays.
  final List<CourtDot> dots;

  /// Optional highlight for the last tapped position.
  final Offset? lastTapMetres;

  /// Team names for labelling each side.
  final String homeTeamName;
  final String awayTeamName;

  /// Which team is currently attacking (determines direction arrow).
  final AttackingTeam attackingTeam;

  /// Current half — in HZ 2 the sides swap.
  final int currentHalf;

  const InteractiveCourt({
    super.key,
    required this.onCourtTap,
    this.dots = const [],
    this.lastTapMetres,
    this.homeTeamName = 'Heim',
    this.awayTeamName = 'Gast',
    this.attackingTeam = AttackingTeam.home,
    this.currentHalf = 1,
  });

  // Court dimensions in metres.
  static const double courtLength = 40.0;
  static const double courtWidth = 20.0;

  @override
  Widget build(BuildContext context) {
    return RepaintBoundary(
      child: LayoutBuilder(
        builder: (context, constraints) {
          // Maintain 2:1 aspect ratio (40×20).
          final maxW = constraints.maxWidth;
          final maxH = constraints.maxHeight;
          final aspectRatio = courtLength / courtWidth; // 2.0

          double w, h;
          if (maxW / maxH > aspectRatio) {
            h = maxH;
            w = h * aspectRatio;
          } else {
            w = maxW;
            h = w / aspectRatio;
          }

          // In HZ 2, teams swap sides.
          final homeOnLeft = currentHalf == 1;

          return Center(
            child: GestureDetector(
              onTapUp: (details) {
                // Convert pixel → metres.
                final pixelX = details.localPosition.dx;
                final pixelY = details.localPosition.dy;
                final metreX = (pixelX / w) * courtLength;
                final metreY = (pixelY / h) * courtWidth;

                // Clamp to bounds.
                final clampedX = metreX.clamp(0.0, courtLength);
                final clampedY = metreY.clamp(0.0, courtWidth);

                onCourtTap(
                  double.parse(clampedX.toStringAsFixed(2)),
                  double.parse(clampedY.toStringAsFixed(2)),
                );
              },
              child: SizedBox(
                width: w,
                height: h,
                child: CustomPaint(
                  painter: _CourtPainter(
                    dots: dots,
                    lastTap: lastTapMetres,
                    courtPixelWidth: w,
                    courtPixelHeight: h,
                    homeTeamName: homeTeamName,
                    awayTeamName: awayTeamName,
                    attackingTeam: attackingTeam,
                    homeOnLeft: homeOnLeft,
                  ),
                  size: Size(w, h),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

/// A dot to render on the court (for shot history / heatmap preview).
class CourtDot {
  final double x; // metres
  final double y; // metres
  final Color color;
  final double radius;

  const CourtDot({
    required this.x,
    required this.y,
    this.color = Colors.red,
    this.radius = 5.0,
  });
}

/// Custom painter that draws a regulation handball court with team labels.
class _CourtPainter extends CustomPainter {
  final List<CourtDot> dots;
  final Offset? lastTap;
  final double courtPixelWidth;
  final double courtPixelHeight;
  final String homeTeamName;
  final String awayTeamName;
  final AttackingTeam attackingTeam;
  final bool homeOnLeft;

  static const Color homeColor = Color(0xFF00E5FF);
  static const Color awayColor = Color(0xFFF59E0B);

  _CourtPainter({
    required this.dots,
    this.lastTap,
    required this.courtPixelWidth,
    required this.courtPixelHeight,
    required this.homeTeamName,
    required this.awayTeamName,
    required this.attackingTeam,
    required this.homeOnLeft,
  });

  // Conversion helpers.
  double _mx(double metres) =>
      (metres / InteractiveCourt.courtLength) * courtPixelWidth;
  double _my(double metres) =>
      (metres / InteractiveCourt.courtWidth) * courtPixelHeight;

  Color get _leftTeamColor => homeOnLeft ? homeColor : awayColor;
  Color get _rightTeamColor => homeOnLeft ? awayColor : homeColor;
  String get _leftTeamName => homeOnLeft ? homeTeamName : awayTeamName;
  String get _rightTeamName => homeOnLeft ? awayTeamName : homeTeamName;

  @override
  void paint(Canvas canvas, Size size) {
    _drawBackground(canvas, size);
    _drawOuterBoundary(canvas, size);
    _drawCentreLine(canvas, size);
    _drawCentreCircle(canvas, size);
    _drawGoalAreas(canvas, size);
    _drawGoals(canvas, size);
    _drawTeamLabels(canvas, size);
    _drawAttackArrow(canvas, size);
    _drawDots(canvas);
    _drawLastTap(canvas);
  }

  void _drawBackground(Canvas canvas, Size size) {
    final paint = Paint()..color = const Color(0xFF1A2332);
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(0, 0, size.width, size.height),
        const Radius.circular(8),
      ),
      paint,
    );
  }

  void _drawOuterBoundary(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white.withValues(alpha: 0.3)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(0, 0, size.width, size.height),
        const Radius.circular(8),
      ),
      paint,
    );
  }

  void _drawCentreLine(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white.withValues(alpha: 0.2)
      ..strokeWidth = 1.5;
    final centerX = size.width / 2;
    canvas.drawLine(
      Offset(centerX, 0),
      Offset(centerX, size.height),
      paint,
    );
  }

  void _drawCentreCircle(Canvas canvas, Size _) {
    final paint = Paint()
      ..color = Colors.white.withValues(alpha: 0.15)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5;
    canvas.drawCircle(
      Offset(_mx(20), _my(10)),
      _my(4.5),
      paint,
    );
  }

  void _drawGoalAreas(Canvas canvas, Size _) {
    _drawGoalAreaSide(canvas, isLeft: true, teamColor: _leftTeamColor);
    _drawGoalAreaSide(canvas, isLeft: false, teamColor: _rightTeamColor);
  }

  void _drawGoalAreaSide(Canvas canvas,
      {required bool isLeft, required Color teamColor}) {
    final centreY = _my(10);
    final sixM = _mx(6);
    final goalLineX = isLeft ? 0.0 : courtPixelWidth;

    // 6m area — filled with team colour tint
    final fillPaint = Paint()
      ..color = teamColor.withValues(alpha: 0.08)
      ..style = PaintingStyle.fill;

    final strokePaint = Paint()
      ..color = teamColor.withValues(alpha: 0.5)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;

    // Draw the 6m arc.
    final sixArcRect = Rect.fromCenter(
      center: Offset(goalLineX, centreY),
      width: sixM * 2,
      height: _my(6) * 2,
    );
    final startAngle = isLeft ? -math.pi / 2 : math.pi / 2;
    canvas.drawArc(sixArcRect, startAngle, math.pi, false, fillPaint);
    canvas.drawArc(sixArcRect, startAngle, math.pi, false, strokePaint);

    // 9m dashed arc.
    final nineM = _mx(9);
    final ninePaint = Paint()
      ..color = teamColor.withValues(alpha: 0.2)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;
    final nineArcRect = Rect.fromCenter(
      center: Offset(goalLineX, centreY),
      width: nineM * 2,
      height: _my(9) * 2,
    );
    _drawDashedArc(canvas, nineArcRect, startAngle, math.pi, ninePaint);

    // 7m penalty mark.
    final direction = isLeft ? 1.0 : -1.0;
    final penaltyX = goalLineX + direction * _mx(7);
    final penaltyPaint = Paint()
      ..color = Colors.white.withValues(alpha: 0.5)
      ..style = PaintingStyle.fill;
    canvas.drawCircle(Offset(penaltyX, centreY), 3, penaltyPaint);
  }

  void _drawDashedArc(
    Canvas canvas,
    Rect rect,
    double startAngle,
    double sweepAngle,
    Paint paint,
  ) {
    const dashCount = 20;
    final dashSweep = sweepAngle / (dashCount * 2);
    for (int i = 0; i < dashCount; i++) {
      final angle = startAngle + (i * 2 * dashSweep);
      canvas.drawArc(rect, angle, dashSweep, false, paint);
    }
  }

  void _drawGoals(Canvas canvas, Size _) {
    // Goal width = 3m, centred on the goal line.
    final goalHalfH = _my(1.5);
    final centreY = _my(10);

    // Left goal — coloured by team
    final leftGoalPaint = Paint()
      ..color = _leftTeamColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 4;
    canvas.drawLine(
      Offset(0, centreY - goalHalfH),
      Offset(0, centreY + goalHalfH),
      leftGoalPaint,
    );

    // Right goal
    final rightGoalPaint = Paint()
      ..color = _rightTeamColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 4;
    canvas.drawLine(
      Offset(courtPixelWidth, centreY - goalHalfH),
      Offset(courtPixelWidth, centreY + goalHalfH),
      rightGoalPaint,
    );
  }

  void _drawTeamLabels(Canvas canvas, Size size) {
    // Left team label
    _drawLabel(
      canvas,
      _leftTeamName,
      Offset(8, size.height - 8),
      _leftTeamColor,
      TextAlign.left,
    );

    // Right team label
    _drawLabel(
      canvas,
      _rightTeamName,
      Offset(size.width - 8, size.height - 8),
      _rightTeamColor,
      TextAlign.right,
    );
  }

  void _drawLabel(
    Canvas canvas,
    String text,
    Offset position,
    Color color,
    TextAlign align,
  ) {
    final textSpan = TextSpan(
      text: text,
      style: TextStyle(
        color: color.withValues(alpha: 0.8),
        fontSize: 11,
        fontWeight: FontWeight.w700,
        letterSpacing: 0.5,
      ),
    );
    final textPainter = TextPainter(
      text: textSpan,
      textDirection: TextDirection.ltr,
      textAlign: align,
    );
    textPainter.layout();

    // Background pill
    final bgWidth = textPainter.width + 12;
    final bgHeight = textPainter.height + 6;
    final bgX = align == TextAlign.left
        ? position.dx
        : position.dx - bgWidth;
    final bgY = position.dy - bgHeight;

    final bgPaint = Paint()
      ..color = color.withValues(alpha: 0.12);
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(bgX, bgY, bgWidth, bgHeight),
        const Radius.circular(4),
      ),
      bgPaint,
    );

    // Border
    final borderPaint = Paint()
      ..color = color.withValues(alpha: 0.3)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(bgX, bgY, bgWidth, bgHeight),
        const Radius.circular(4),
      ),
      borderPaint,
    );

    textPainter.paint(
      canvas,
      Offset(bgX + 6, bgY + 3),
    );
  }

  void _drawAttackArrow(Canvas canvas, Size size) {
    // Determine which direction the attacking team is shooting.
    final bool attackingRight;
    if (attackingTeam == AttackingTeam.home) {
      attackingRight = homeOnLeft; // Home shoots right when home goal is on left
    } else {
      attackingRight = !homeOnLeft; // Away shoots left when home goal is on left
    }

    final attackColor = attackingTeam == AttackingTeam.home
        ? homeColor
        : awayColor;

    final centerY = size.height / 2;
    final centerX = size.width / 2;

    // Arrow near center
    final arrowLength = 30.0;
    final startX = attackingRight
        ? centerX - arrowLength / 2
        : centerX + arrowLength / 2;
    final endX = attackingRight
        ? centerX + arrowLength / 2
        : centerX - arrowLength / 2;

    // Arrow shaft
    final arrowPaint = Paint()
      ..color = attackColor.withValues(alpha: 0.6)
      ..strokeWidth = 2.5
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(
      Offset(startX, centerY),
      Offset(endX, centerY),
      arrowPaint,
    );

    // Arrowhead
    final headSize = 8.0;
    final headDirection = attackingRight ? 1.0 : -1.0;
    final path = Path()
      ..moveTo(endX, centerY)
      ..lineTo(endX - headDirection * headSize, centerY - headSize / 2)
      ..lineTo(endX - headDirection * headSize, centerY + headSize / 2)
      ..close();
    final headPaint = Paint()
      ..color = attackColor.withValues(alpha: 0.6)
      ..style = PaintingStyle.fill;
    canvas.drawPath(path, headPaint);

    // "Angriff" text above arrow
    final textSpan = TextSpan(
      text: 'Angriff',
      style: TextStyle(
        color: attackColor.withValues(alpha: 0.45),
        fontSize: 9,
        fontWeight: FontWeight.w600,
        letterSpacing: 1,
      ),
    );
    final textPainter = TextPainter(
      text: textSpan,
      textDirection: TextDirection.ltr,
      textAlign: TextAlign.center,
    );
    textPainter.layout();
    textPainter.paint(
      canvas,
      Offset(centerX - textPainter.width / 2, centerY - 18),
    );
  }

  void _drawDots(Canvas canvas) {
    for (final dot in dots) {
      final paint = Paint()
        ..color = dot.color.withValues(alpha: 0.7)
        ..style = PaintingStyle.fill;
      canvas.drawCircle(
        Offset(_mx(dot.x), _my(dot.y)),
        dot.radius,
        paint,
      );
    }
  }

  void _drawLastTap(Canvas canvas) {
    if (lastTap == null) return;
    final cx = _mx(lastTap!.dx);
    final cy = _my(lastTap!.dy);

    final teamColor = attackingTeam == AttackingTeam.home
        ? homeColor
        : awayColor;

    final circlePaint = Paint()
      ..color = teamColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;
    canvas.drawCircle(Offset(cx, cy), 12, circlePaint);

    final dotPaint = Paint()
      ..color = teamColor
      ..style = PaintingStyle.fill;
    canvas.drawCircle(Offset(cx, cy), 4, dotPaint);

    // Crosshair lines
    final linePaint = Paint()
      ..color = teamColor.withValues(alpha: 0.5)
      ..strokeWidth = 1;
    canvas.drawLine(Offset(cx - 18, cy), Offset(cx - 6, cy), linePaint);
    canvas.drawLine(Offset(cx + 6, cy), Offset(cx + 18, cy), linePaint);
    canvas.drawLine(Offset(cx, cy - 18), Offset(cx, cy - 6), linePaint);
    canvas.drawLine(Offset(cx, cy + 6), Offset(cx, cy + 18), linePaint);

    // Coordinate label
    final coordSpan = TextSpan(
      text: '${lastTap!.dx.toStringAsFixed(1)}m, ${lastTap!.dy.toStringAsFixed(1)}m',
      style: TextStyle(
        color: teamColor.withValues(alpha: 0.7),
        fontSize: 9,
        fontWeight: FontWeight.w500,
      ),
    );
    final coordPainter = TextPainter(
      text: coordSpan,
      textDirection: TextDirection.ltr,
    );
    coordPainter.layout();
    coordPainter.paint(canvas, Offset(cx + 16, cy - 16));
  }

  @override
  bool shouldRepaint(covariant _CourtPainter oldDelegate) =>
      dots != oldDelegate.dots ||
      lastTap != oldDelegate.lastTap ||
      attackingTeam != oldDelegate.attackingTeam ||
      homeOnLeft != oldDelegate.homeOnLeft;
}

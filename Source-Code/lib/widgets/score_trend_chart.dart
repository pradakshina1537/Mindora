import 'package:material_ui/material_ui.dart';

import '../models/quiz_attempt.dart';

/// Visualizes recent quiz accuracy percentages (up to the last 10 attempts)
/// as a responsive Material 3 line-and-area trend chart.
class ScoreTrendChart extends StatelessWidget {
  const ScoreTrendChart({
    super.key,
    required this.attempts,
    this.title = 'Recent Quiz Accuracy Trend',
  });

  final List<QuizAttempt> attempts;
  final String title;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    // Order oldest-to-newest left-to-right for up to the latest 10 attempts.
    final ordered = attempts.toList(growable: true)
      ..sort((a, b) {
        final aTime = a.completedAt ?? a.startedAt;
        final bTime = b.completedAt ?? b.startedAt;
        return aTime.compareTo(bTime);
      });
    final points = ordered.length > 10
        ? ordered.sublist(ordered.length - 10)
        : ordered;

    return Card(
      key: const Key('score_trend_chart_card'),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Row(
              children: <Widget>[
                Expanded(
                  child: Text(
                    title,
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                Text(
                  'Last ${points.length} runs',
                  style: theme.textTheme.labelMedium?.copyWith(
                    color: colors.onSurfaceVariant,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            if (points.isEmpty)
              Container(
                key: const Key('score_trend_empty'),
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: colors.surfaceContainerLow,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  'Complete a quiz to visualize your accuracy trend.',
                  textAlign: TextAlign.center,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: colors.onSurfaceVariant,
                  ),
                ),
              )
            else ...<Widget>[
              SizedBox(
                height: 140,
                width: double.infinity,
                child: CustomPaint(
                  key: const Key('score_trend_canvas'),
                  painter: _TrendLinePainter(
                    percentages:
                        points.map((a) => a.accuracyPercent.toDouble()).toList(),
                    lineColor: colors.primary,
                    fillColor: colors.primaryContainer.withValues(alpha: 0.45),
                    gridColor: colors.outlineVariant,
                    dotFill: colors.surface,
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: <Widget>[
                  Text(
                    'Run 1 (${points.first.accuracyPercent}%)',
                    style: theme.textTheme.labelSmall?.copyWith(
                      color: colors.onSurfaceVariant,
                    ),
                  ),
                  Text(
                    'Latest (${points.last.accuracyPercent}%)',
                    style: theme.textTheme.labelSmall?.copyWith(
                      color: colors.primary,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _TrendLinePainter extends CustomPainter {
  const _TrendLinePainter({
    required this.percentages,
    required this.lineColor,
    required this.fillColor,
    required this.gridColor,
    required this.dotFill,
  });

  final List<double> percentages;
  final Color lineColor;
  final Color fillColor;
  final Color gridColor;
  final Color dotFill;

  @override
  void paint(Canvas canvas, Size size) {
    const double padX = 12;
    const double padY = 12;
    final chartW = (size.width - padX * 2).clamp(1.0, double.infinity);
    final chartH = (size.height - padY * 2).clamp(1.0, double.infinity);

    final gridPaint = Paint()
      ..color = gridColor.withValues(alpha: 0.6)
      ..strokeWidth = 1;

    for (final ratio in <double>[0.0, 0.5, 1.0]) {
      final y = padY + chartH * ratio;
      canvas.drawLine(
        Offset(padX, y),
        Offset(padX + chartW, y),
        gridPaint,
      );
    }

    final offsets = <Offset>[];
    for (int i = 0; i < percentages.length; i++) {
      final x = percentages.length == 1
          ? padX + chartW / 2
          : padX + (i / (percentages.length - 1)) * chartW;
      final normalized = (percentages[i] / 100.0).clamp(0.0, 1.0);
      final y = padY + chartH * (1.0 - normalized);
      offsets.add(Offset(x, y));
    }

    if (offsets.length >= 2) {
      final areaPath = Path()
        ..moveTo(offsets.first.dx, padY + chartH)
        ..lineTo(offsets.first.dx, offsets.first.dy);
      final linePath = Path()..moveTo(offsets.first.dx, offsets.first.dy);

      for (int i = 1; i < offsets.length; i++) {
        areaPath.lineTo(offsets[i].dx, offsets[i].dy);
        linePath.lineTo(offsets[i].dx, offsets[i].dy);
      }

      areaPath
        ..lineTo(offsets.last.dx, padY + chartH)
        ..close();

      canvas.drawPath(
        areaPath,
        Paint()
          ..color = fillColor
          ..style = PaintingStyle.fill,
      );

      canvas.drawPath(
        linePath,
        Paint()
          ..color = lineColor
          ..strokeWidth = 3
          ..strokeCap = StrokeCap.round
          ..strokeJoin = StrokeJoin.round
          ..style = PaintingStyle.stroke,
      );
    }

    final dotStroke = Paint()
      ..color = lineColor
      ..strokeWidth = 2.5
      ..style = PaintingStyle.stroke;
    final dotCenter = Paint()
      ..color = dotFill
      ..style = PaintingStyle.fill;

    for (final pt in offsets) {
      canvas.drawCircle(pt, 5, dotCenter);
      canvas.drawCircle(pt, 5, dotStroke);
    }
  }

  @override
  bool shouldRepaint(covariant _TrendLinePainter oldDelegate) {
    return oldDelegate.percentages != percentages ||
        oldDelegate.lineColor != lineColor ||
        oldDelegate.fillColor != fillColor;
  }
}

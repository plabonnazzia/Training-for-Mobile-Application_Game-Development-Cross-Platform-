import 'dart:math' as math;

import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../models/ledger_entry.dart';

class WeeklyBarChart extends StatelessWidget {
  const WeeklyBarChart({
    super.key,
    required this.summaries,
  });

  final List<DailyLedgerSummary> summaries;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final dayFormat = DateFormat('E');

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                _LegendDot(color: colorScheme.primary, label: 'Income'),
                const SizedBox(width: 14),
                _LegendDot(color: colorScheme.error, label: 'Expense'),
              ],
            ),
            const SizedBox(height: 12),
            Semantics(
              label: '7-day income and expense bar chart',
              child: SizedBox(
                height: 180,
                child: CustomPaint(
                  painter: WeeklyChartPainter(
                    summaries: summaries,
                    incomeColor: colorScheme.primary,
                    expenseColor: colorScheme.error,
                    gridColor: colorScheme.outlineVariant,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: summaries
                  .map(
                    (s) => Text(
                      dayFormat.format(s.day),
                      style: Theme.of(context).textTheme.labelSmall,
                    ),
                  )
                  .toList(),
            ),
          ],
        ),
      ),
    );
  }
}

class _LegendDot extends StatelessWidget {
  const _LegendDot({
    required this.color,
    required this.label,
  });

  final Color color;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 10,
          height: 10,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(3),
          ),
        ),
        const SizedBox(width: 6),
        Text(label, style: Theme.of(context).textTheme.labelMedium),
      ],
    );
  }
}

class WeeklyChartPainter extends CustomPainter {
  const WeeklyChartPainter({
    required this.summaries,
    required this.incomeColor,
    required this.expenseColor,
    required this.gridColor,
  });

  final List<DailyLedgerSummary> summaries;
  final Color incomeColor;
  final Color expenseColor;
  final Color gridColor;

  @override
  void paint(Canvas canvas, Size size) {
    if (summaries.isEmpty) return;

    final maxAmount = summaries.fold<double>(
      100,
      (prev, s) => math.max(prev, math.max(s.income, s.expense)),
    );

    final gridPaint = Paint()
      ..color = gridColor.withValues(alpha: 0.45)
      ..strokeWidth = 1;

    for (var i = 0; i <= 3; i++) {
      final y = size.height * (i / 3);
      canvas.drawLine(Offset(0, y), Offset(size.width, y), gridPaint);
    }

    final slotWidth = size.width / summaries.length;
    final barWidth = math.min(slotWidth * 0.28, 16.0);
    final incomePaint = Paint()..color = incomeColor;
    final expensePaint = Paint()..color = expenseColor;

    for (var i = 0; i < summaries.length; i++) {
      final item = summaries[i];
      final centerX = slotWidth * i + slotWidth / 2;

      final incomeHeight = (item.income / maxAmount) * (size.height - 8);
      final expenseHeight = (item.expense / maxAmount) * (size.height - 8);

      final incomeRect = RRect.fromRectAndRadius(
        Rect.fromLTWH(
          centerX - barWidth - 2,
          size.height - incomeHeight,
          barWidth,
          incomeHeight,
        ),
        const Radius.circular(4),
      );
      final expenseRect = RRect.fromRectAndRadius(
        Rect.fromLTWH(
          centerX + 2,
          size.height - expenseHeight,
          barWidth,
          expenseHeight,
        ),
        const Radius.circular(4),
      );

      if (item.income > 0) {
        canvas.drawRRect(incomeRect, incomePaint);
      }
      if (item.expense > 0) {
        canvas.drawRRect(expenseRect, expensePaint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant WeeklyChartPainter oldDelegate) {
    return oldDelegate.summaries != summaries ||
        oldDelegate.incomeColor != incomeColor ||
        oldDelegate.expenseColor != expenseColor;
  }
}

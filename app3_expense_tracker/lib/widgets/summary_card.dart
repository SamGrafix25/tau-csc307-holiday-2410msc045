import 'package:flutter/material.dart';

import '../utils/format.dart';

class SummaryCard extends StatelessWidget {
  const SummaryCard({super.key, required this.income, required this.expense});

  final double income;
  final double expense;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    final used = income > 0 ? expense / income : (expense > 0 ? 1.0 : 0.0);

    return Card(
      color: colors.primaryContainer,
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Balance'),
            FittedBox(
              child: Text(money(income - expense), style: text.displaySmall),
            ),
            const SizedBox(height: 12),
            LinearProgressIndicator(
              value: used.clamp(0.0, 1.0),
              minHeight: 8,
                            color: used > 1 ? colors.error : colors.primary,
            ),
            const SizedBox(height: 4),
            Text(
              income > 0
                  ? '${(used * 100).toStringAsFixed(1)}% of income spent'
                  : 'No income added yet',
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 24,
              runSpacing: 8,
              children: [
                Text('Income: ${money(income)}'),
                Text('Expense: ${money(expense)}'),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
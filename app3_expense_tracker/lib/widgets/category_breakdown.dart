import 'package:flutter/material.dart';

import '../models/transaction.dart';
import '../utils/format.dart';

class CategoryBreakdown extends StatelessWidget {
  const CategoryBreakdown({super.key, required this.items});

  final List<Transaction> items;

  @override
  Widget build(BuildContext context) {
    final totals = <String, double>{};
    for (final t in items.where((t) => t.type == TxType.expense)) {
      totals[t.category] = (totals[t.category] ?? 0) + t.amount;
    }
    if (totals.isEmpty) return const SizedBox.shrink();

    final sum = totals.values.reduce((a, b) => a + b);
    final sorted = totals.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));

    return Card(
      child: ExpansionTile(
        title: const Text('Where your money went'),
        childrenPadding: const EdgeInsets.all(16),
        initiallyExpanded: true,
        shape: const Border(),
        collapsedShape: const Border(),
        children: [
          for (final e in sorted) ...[
            Row(
              children: [
                Expanded(child: Text(e.key)),
                Text(money(e.value)),
              ],
            ),
            const SizedBox(height: 4),
            LinearProgressIndicator(value: e.value / sum, minHeight: 6),
            const SizedBox(height: 12),
          ],
        ],
      ),
    );
  }
}

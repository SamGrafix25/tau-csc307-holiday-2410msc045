import 'package:flutter/material.dart';

import '../models/transaction.dart';
import '../utils/format.dart';

class TransactionTile extends StatelessWidget {
  const TransactionTile({
    super.key,
    required this.transaction,
    required this.onDelete,
  });

  final Transaction transaction;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final isIncome = transaction.type == TxType.income;

    return Dismissible(
      key: ValueKey(transaction.id),
      direction: DismissDirection.endToStart,
      onDismissed: (_) => onDelete(),
      background: Container(
        color: colors.errorContainer,
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 24),
        child: Icon(Icons.delete, color: colors.onErrorContainer),
      ),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: isIncome
              ? colors.primaryContainer
              : colors.errorContainer,
          child: Icon(isIncome ? Icons.south_west : Icons.north_east),
        ),
        title: Text(
          transaction.title,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        subtitle: Text(
          '${transaction.category}, ${shortDate(transaction.date)}',
        ),
        trailing: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 130),
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              '${isIncome ? '+' : '-'} ${money(transaction.amount)}',
              style: TextStyle(
                color: isIncome ? colors.primary : colors.error,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

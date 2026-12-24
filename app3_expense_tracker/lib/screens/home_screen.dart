import 'package:flutter/material.dart';

import '../models/transaction.dart';
import '../widgets/summary_card.dart';
import '../widgets/transaction_tile.dart';
import 'add_transaction_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<Transaction> _items = [];
  TxType? _typeFilter; // null means all
  String? _categoryFilter;

  double _total(TxType type) => _items
      .where((t) => t.type == type)
      .fold(0, (sum, t) => sum + t.amount);

  List<Transaction> get _visible => _items
      .where((t) => _typeFilter == null || t.type == _typeFilter)
      .where((t) => _categoryFilter == null || t.category == _categoryFilter)
      .toList()
    ..sort((a, b) => b.date.compareTo(a.date));

  Future<void> _add() async {
    final created = await Navigator.push<Transaction>(
      context,
      MaterialPageRoute(builder: (_) => const AddTransactionScreen()),
    );
    if (created != null && mounted) setState(() => _items.add(created));
  }

  void _delete(Transaction item) {
    final index = _items.indexOf(item);
    setState(() => _items.removeAt(index));
    ScaffoldMessenger.of(context)
      ..clearSnackBars()
      ..showSnackBar(
        SnackBar(
          content: Text('Deleted "${item.title}"'),
          persist: false,
          action: SnackBarAction(
            label: 'Undo',
            onPressed: () => setState(
              () => _items.insert(index.clamp(0, _items.length), item),
            ),
          ),
        ),
      );
  }

  Widget _filters() {
    final options = [
      if (_typeFilter != TxType.expense) ...categories[TxType.income]!,
      if (_typeFilter != TxType.income) ...categories[TxType.expense]!,
    ];

    return Wrap(
      spacing: 8,
      runSpacing: 8,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        for (final (label, type) in const [
          ('All', null),
          ('Income', TxType.income),
          ('Expense', TxType.expense),
        ])
          ChoiceChip(
            label: Text(label),
            selected: _typeFilter == type,
            onSelected: (_) => setState(() {
              _typeFilter = type;
              _categoryFilter = null;
            }),
          ),
        DropdownButton<String?>(
          value: _categoryFilter,
          items: [
            const DropdownMenuItem(value: null, child: Text('All categories')),
            for (final c in options) DropdownMenuItem(value: c, child: Text(c)),
          ],
          onChanged: (v) => setState(() => _categoryFilter = v),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final visible = _visible;

    return Scaffold(
      appBar: AppBar(title: const Text('Budget tracker')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _add,
        icon: const Icon(Icons.add),
        label: const Text('Add'),
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 600),
            child: CustomScrollView(
              slivers: [
                SliverPadding(
                  padding: const EdgeInsets.all(16),
                  sliver: SliverList.list(
                    children: [
                      SummaryCard(
                        income: _total(TxType.income),
                        expense: _total(TxType.expense),
                      ),
                      const SizedBox(height: 16),
                      _filters(),
                    ],
                  ),
                ),
                if (visible.isEmpty)
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.all(24),
                      child: Text(
                        _items.isEmpty
                            ? 'No transactions yet. Tap Add to record one.'
                            : 'Nothing matches these filters.',
                        textAlign: TextAlign.center,
                      ),
                    ),
                  )
                else
                  SliverList.builder(
                    itemCount: visible.length,
                    itemBuilder: (_, i) => TransactionTile(
                      key: ValueKey(visible[i].id),
                      transaction: visible[i],
                      onDelete: () => _delete(visible[i]),
                    ),
                  ),
                const SliverToBoxAdapter(child: SizedBox(height: 88)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
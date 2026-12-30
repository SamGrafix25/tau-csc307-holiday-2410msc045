import 'package:flutter/material.dart';

import '../models/transaction.dart';
import '../utils/storage.dart';
import '../utils/theme.dart';
import '../widgets/category_breakdown.dart';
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
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    loadTransactions().then((saved) {
      if (!mounted) return;
      setState(() {
        _items.addAll(saved);
        _loading = false;
      });
    });
  }

  void _update(VoidCallback change) {
    setState(change);
    saveTransactions(_items);
  }

  double _total(TxType type) =>
      _items.where((t) => t.type == type).fold(0, (sum, t) => sum + t.amount);

  List<Transaction> get _visible =>
      _items
          .where((t) => _typeFilter == null || t.type == _typeFilter)
          .where(
            (t) => _categoryFilter == null || t.category == _categoryFilter,
          )
          .toList()
        ..sort((a, b) => b.date.compareTo(a.date));

  Future<void> _add() async {
    final created = await Navigator.push<Transaction>(
      context,
      MaterialPageRoute(builder: (_) => const AddTransactionScreen()),
    );
    if (created != null && mounted) _update(() => _items.add(created));
  }

  void _delete(Transaction item) {
    final index = _items.indexOf(item);
    _update(() => _items.removeAt(index));
    ScaffoldMessenger.of(context)
      ..clearSnackBars()
      ..showSnackBar(
        SnackBar(
          content: Text('Deleted "${item.title}"'),
          persist: false,
          action: SnackBarAction(
            label: 'Undo',
            onPressed: () => _update(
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
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final overview = SliverPadding(
      padding: const EdgeInsets.all(16),
      sliver: SliverList.list(
        children: [
          SummaryCard(
            income: _total(TxType.income),
            expense: _total(TxType.expense),
          ),
          const SizedBox(height: 8),
          CategoryBreakdown(items: _items),
        ],
      ),
    );

    final history = [
      SliverPadding(
        padding: const EdgeInsets.all(16),
        sliver: SliverToBoxAdapter(child: _filters()),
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
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Budget tracker'),
        actions: [
          IconButton(
            tooltip: 'Switch light or dark mode',
            icon: Icon(isDark ? Icons.light_mode : Icons.dark_mode),
            onPressed: () =>
                themeMode.value = isDark ? ThemeMode.light : ThemeMode.dark,
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _loading ? null : _add,
        icon: const Icon(Icons.add),
        label: const Text('Add'),
      ),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (_, box) {
            final wide = box.maxWidth >= 900;

            return Center(
              child: ConstrainedBox(
                constraints: BoxConstraints(maxWidth: wide ? 1200 : 600),
                child: wide
                    ? Row(
                        children: [
                          Expanded(
                            child: CustomScrollView(
                              primary: false,
                              slivers: [overview],
                            ),
                          ),
                          Expanded(
                            child: CustomScrollView(
                              primary: false,
                              slivers: history,
                            ),
                          ),
                        ],
                      )
                    : CustomScrollView(slivers: [overview, ...history]),
              ),
            );
          },
        ),
      ),
    );
  }
}

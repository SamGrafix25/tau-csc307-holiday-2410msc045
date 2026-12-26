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
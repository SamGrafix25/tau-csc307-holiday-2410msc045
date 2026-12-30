import 'package:flutter/material.dart';

import '../models/transaction.dart';
import '../utils/format.dart';

class AddTransactionScreen extends StatefulWidget {
  const AddTransactionScreen({super.key});

  @override
  State<AddTransactionScreen> createState() => _AddTransactionScreenState();
}

class _AddTransactionScreenState extends State<AddTransactionScreen> {
  final _formKey = GlobalKey<FormState>();
  final _title = TextEditingController();
  final _amount = TextEditingController();
  TxType _type = TxType.expense;
  String _category = categories[TxType.expense]!.first;
  DateTime _date = DateTime.now();

  @override
  void dispose() {
    _title.dispose();
    _amount.dispose();
    super.dispose();
  }

  double? _parse(String? input) =>
      double.tryParse((input ?? '').replaceAll(',', '').trim());

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _date,
      firstDate: DateTime(2020),
      lastDate: DateTime.now(),
    );
    if (picked != null && mounted) setState(() => _date = picked);
  }

  void _save() {
    if (!_formKey.currentState!.validate()) return;
    Navigator.pop(
      context,
      Transaction(
        id: DateTime.now().microsecondsSinceEpoch.toString(),
        title: _title.text.trim(),
        amount: _parse(_amount.text)!,
        type: _type,
        category: _category,
        date: _date,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Add transaction')),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 600),
          child: Form(
            key: _formKey,
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                spacing: 16,
                children: [
                  SegmentedButton<TxType>(
                    segments: const [
                      ButtonSegment(
                        value: TxType.expense,
                        label: Text('Expense'),
                      ),
                      ButtonSegment(
                        value: TxType.income,
                        label: Text('Income'),
                      ),
                    ],
                    selected: {_type},
                    onSelectionChanged: (selection) => setState(() {
                      _type = selection.first;
                      _category = categories[_type]!.first;
                    }),
                  ),
                  TextFormField(
                    controller: _title,
                    decoration: const InputDecoration(labelText: 'Title'),
                    validator: (v) =>
                        (v ?? '').trim().isEmpty ? 'Enter a title' : null,
                  ),
                  TextFormField(
                    controller: _amount,
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    decoration: const InputDecoration(labelText: 'Amount (₦)'),
                    validator: (v) {
                      final n = _parse(v);
                      return n == null || !n.isFinite || n <= 0
                          ? 'Enter an amount above 0'
                          : null;
                    },
                  ),
                  DropdownButtonFormField<String>(
                    key: ValueKey(_type),
                    initialValue: _category,
                    decoration: const InputDecoration(labelText: 'Category'),
                    items: [
                      for (final c in categories[_type]!)
                        DropdownMenuItem(value: c, child: Text(c)),
                    ],
                    onChanged: (v) => _category = v!,
                  ),
                  OutlinedButton.icon(
                    onPressed: _pickDate,
                    icon: const Icon(Icons.calendar_today),
                    label: Text('Date: ${shortDate(_date)}'),
                  ),
                  FilledButton(
                    onPressed: _save,
                    child: const Text('Save transaction'),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

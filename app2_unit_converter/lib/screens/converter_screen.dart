import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../logic/unit_converter.dart';
import '../widgets/result_card.dart';

class ConverterScreen extends StatefulWidget {
  const ConverterScreen({super.key});

  @override
  State<ConverterScreen> createState() => _ConverterScreenState();
}

class _ConverterScreenState extends State<ConverterScreen>
    with AutomaticKeepAliveClientMixin {
  String _category = 'Length';
  String _from = 'Metres';
  String _to = 'Kilometres';
  String _input = '';

  @override
  bool get wantKeepAlive => true;

  String? get _error {
    if (_input.isEmpty) return null;
    final value = double.tryParse(_input);
    if (value == null || !value.isFinite) return 'Enter a valid number';
    if (_category == 'Temperature') {
      if (toCelsius(value, _from) < -273.15) return 'Below absolute zero';
    } else if (value < 0) {
      return 'Value cannot be negative';
    }
    return null;
  }

  String get _result {
    if (_input.isEmpty || _error != null) return '-';
    final output = convert(_category, double.parse(_input), _from, _to);
    return '${double.parse(output.toStringAsPrecision(8))} $_to';
  }

  void _swapUnits() {
    setState(() {
      final oldFrom = _from;
      _from = _to;
      _to = oldFrom;
    });
  }

  Future<void> _copyResult() async {
    final messenger = ScaffoldMessenger.of(context);
    await Clipboard.setData(ClipboardData(text: _result));
    messenger.showSnackBar(const SnackBar(content: Text('Result copied')));
  }

  Widget _dropdown(
    String label,
    String value,
    Iterable<String> items,
    ValueChanged<String> onChanged,
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: InputDecorator(
        decoration: InputDecoration(labelText: label),
        child: DropdownButtonHideUnderline(
          child: DropdownButton<String>(
            value: value,
            isExpanded: true,
            isDense: true,
            items: [
              for (final item in items)
                DropdownMenuItem(value: item, child: Text(item)),
            ],
            onChanged: (item) => setState(() => onChanged(item!)),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    final units = unitCategories[_category]!;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 500),
          child: Column(
            children: [
              _dropdown('Category', _category, unitCategories.keys, (item) {
                _category = item;
                _from = unitCategories[item]![0];
                _to = unitCategories[item]![1];
              }),
              _dropdown('From', _from, units, (item) => _from = item),
              IconButton.filledTonal(
                tooltip: 'Swap units',
                icon: const Icon(Icons.swap_vert),
                onPressed: _swapUnits,
              ),
              const SizedBox(height: 16),
              _dropdown('To', _to, units, (item) => _to = item),
              TextField(
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                  signed: true,
                ),
                decoration: InputDecoration(
                  labelText: 'Value',
                  errorText: _error,
                ),
                onChanged: (text) => setState(() => _input = text.trim()),
              ),
              const SizedBox(height: 24),
              ResultCard(label: 'Result', value: _result),
              const SizedBox(height: 8),
              TextButton.icon(
                onPressed: _result == '-' ? null : _copyResult,
                icon: const Icon(Icons.copy),
                label: const Text('Copy result'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

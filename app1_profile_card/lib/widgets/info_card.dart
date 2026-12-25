import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class InfoCard extends StatelessWidget {
  const InfoCard({super.key, required this.title, required this.items});
  final String title;
  final List<(IconData, String, String)> items;

  Future<void> copy(BuildContext context, String label, String value) async {
    await Clipboard.setData(ClipboardData(text: value));
    if (!context.mounted) return;
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text('$label copied')));
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Column(children: [
          Text(title, style: Theme.of(context).textTheme.titleMedium),
          for (final (icon, label, value) in items)
            ListTile(
              leading: Icon(icon),
              title: Text(value),
              subtitle: Text(label),
              trailing: const Icon(Icons.copy, size: 18),
              onTap: () => copy(context, label, value),
            ),
        ]),
      ),
    );
  }
}
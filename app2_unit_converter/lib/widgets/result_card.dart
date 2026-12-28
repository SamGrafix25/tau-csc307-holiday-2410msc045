import 'package:flutter/material.dart';

class ResultCard extends StatelessWidget {
  const ResultCard({
    super.key,
    required this.label,
    required this.value,
    this.details,
  });

  final String label;
  final String value;
  final String? details;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final color = theme.colorScheme.onPrimaryContainer;

    return Card(
      color: theme.colorScheme.primaryContainer,
      child: SizedBox(
        width: double.infinity,
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              Text(label, style: TextStyle(color: color)),
              const SizedBox(height: 8),
              Text(
                value,
                textAlign: TextAlign.center,
                style: theme.textTheme.headlineMedium?.copyWith(color: color),
              ),
              if (details != null) ...[
                const SizedBox(height: 8),
                Text(
                  details!,
                  textAlign: TextAlign.center,
                  style: TextStyle(color: color),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import '../data/student.dart';

class ProfileHeader extends StatelessWidget {
  const ProfileHeader({super.key});

  String get initials => Student.name
      .split(' ')
      .where((w) => w.isNotEmpty)
      .take(2)
      .map((w) => w[0])
      .join();

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    return Card(
      color: colors.primaryContainer,
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(children: [
          CircleAvatar(
            radius: 52,
            backgroundColor: colors.primary,
            child: Text(initials,
                style: text.headlineLarge?.copyWith(color: colors.onPrimary)),
          ),
          const SizedBox(height: 16),
          Text(Student.name,
              textAlign: TextAlign.center,
              style: text.headlineMedium
                  ?.copyWith(color: colors.onPrimaryContainer)),
          const SizedBox(height: 8),
          Text(Student.bio,
              textAlign: TextAlign.center,
              style: TextStyle(color: colors.onPrimaryContainer)),
        ]),
      ),
    );
  }
}
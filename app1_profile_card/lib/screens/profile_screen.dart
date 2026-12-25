import 'package:flutter/material.dart';
import '../data/student.dart';
import '../widgets/info_card.dart';
import '../widgets/profile_header.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key, required this.dark, required this.onToggle});
  final bool dark;
  final VoidCallback onToggle;

  static const cards = [
    InfoCard(title: 'Academic details', items: [
      (Icons.badge, 'Matric number', Student.matric),
      (Icons.school, 'Department', Student.department),
      (Icons.stairs, 'Level', Student.level),
    ]),
    InfoCard(title: 'Contacts', items: [
      (Icons.email, 'Email', Student.email),
      (Icons.phone, 'Phone', Student.phone),
      (Icons.code, 'GitHub', Student.github),
    ]),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Student ID'), actions: [
        IconButton(
          tooltip: dark ? 'Use light mode' : 'Use dark mode',
          icon: Icon(dark ? Icons.light_mode : Icons.dark_mode),
          onPressed: onToggle,
        ),
      ]),
      body: Align(
        alignment: Alignment.topCenter,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 900),
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              const ProfileHeader(),
              LayoutBuilder(builder: (context, box) {
                if (box.maxWidth < 600) {
                  return const Column(children: cards);
                }
                return Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [for (final c in cards) Expanded(child: c)],
                );
              }),
              const SizedBox(height: 8),
              Wrap(
                alignment: WrapAlignment.center,
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (final s in Student.skills) Chip(label: Text(s)),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
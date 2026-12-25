import 'package:flutter/material.dart';
import '../data/student.dart';
import '../widgets/info_card.dart';
import '../widgets/profile_header.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key, required this.dark, required this.onToggle});
  final bool dark;
  final VoidCallback onToggle;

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
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 440),
            child: Card(
              clipBehavior: Clip.antiAlias,
              elevation: 6,
              child: Column(children: [
                const ProfileHeader(),
                const InfoCard(title: 'Academic details', items: [
                  (Icons.school, 'Department', Student.department),
                  (Icons.stairs, 'Level', Student.level),
                ]),
                const InfoCard(title: 'Contacts', items: [
                  (Icons.email, 'Email', Student.email),
                  (Icons.phone, 'Phone', Student.phone),
                  (Icons.code, 'GitHub', Student.github),
                ]),
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Wrap(spacing: 8, runSpacing: 8, children: [
                    for (final s in Student.skills) Chip(label: Text(s)),
                  ]),
                ),
              ]),
            ),
          ),
        ),
      ),
    );
  }
}
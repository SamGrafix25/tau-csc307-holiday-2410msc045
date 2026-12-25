import 'package:flutter/material.dart';
import '../widgets/profile_header.dart';
import '../data/student.dart';
import '../widgets/info_card.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Student ID')),
      body: Align(
        alignment: Alignment.topCenter,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 900),
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
  const ProfileHeader(),
  const InfoCard(title: 'Academic details', items: [
    (Icons.badge, 'Matric number', Student.matric),
    (Icons.school, 'Department', Student.department),
    (Icons.stairs, 'Level', Student.level),
  ]),
  const InfoCard(title: 'Contacts', items: [
    (Icons.email, 'Email', Student.email),
    (Icons.phone, 'Phone', Student.phone),
    (Icons.code, 'GitHub', Student.github),
  ]),
  const SizedBox(height: 8),
  Wrap(
    alignment: WrapAlignment.center,
    spacing: 8,
    runSpacing: 8,
    children: [for (final s in Student.skills) Chip(label: Text(s))],
  ),
],,
          ),
        ),
      ),
    );
  }
}
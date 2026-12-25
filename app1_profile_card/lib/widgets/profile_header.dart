import 'package:flutter/material.dart';
import '../data/student.dart';

class ProfileHeader extends StatelessWidget {
  const ProfileHeader({super.key});

  static const gold = Color(0xFFF2B84B);

  String get initials => Student.name
      .split(' ')
      .where((w) => w.isNotEmpty)
      .take(2)
      .map((w) => w[0])
      .join();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: const Color(0xFF17254E),
      padding: const EdgeInsets.all(24),
      child: Column(children: [
        const CircleAvatar(
          radius: 52,
          backgroundColor: gold,
          child: SizedBox.shrink(),
        ).withInitials(initials),
        const SizedBox(height: 16),
        const Text(Student.name,
            textAlign: TextAlign.center,
            style: TextStyle(
                color: Colors.white,
                fontSize: 26,
                fontWeight: FontWeight.bold)),
        const SizedBox(height: 4),
        const Text(Student.matric,
            style: TextStyle(color: gold, fontSize: 16, letterSpacing: 1)),
        const SizedBox(height: 12),
        const Text(Student.bio,
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.white70)),
      ]),
    );
  }
}

extension on CircleAvatar {
  Widget withInitials(String initials) => CircleAvatar(
        radius: radius! + 4,
        backgroundColor: backgroundColor,
        child: CircleAvatar(
          radius: radius,
          backgroundColor: Colors.white,
          child: Text(initials,
              style: const TextStyle(
                  color: Color(0xFF17254E),
                  fontSize: 36,
                  fontWeight: FontWeight.bold)),
        ),
      );
}
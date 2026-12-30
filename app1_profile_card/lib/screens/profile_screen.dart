import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../data/student.dart';
import '../widgets/id_card.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key, required this.dark, required this.onToggle});
  final bool dark;
  final VoidCallback onToggle;

  Widget contact(
    BuildContext context,
    IconData icon,
    String label,
    String value,
  ) => ListTile(
    dense: true,
    contentPadding: EdgeInsets.zero,
    leading: CircleAvatar(child: Icon(icon, size: 20)),
    title: Text(value),
    subtitle: Text(label),
    onTap: () async {
      await Clipboard.setData(ClipboardData(text: value));
      if (!context.mounted) return;
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('$label copied')));
    },
  );

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final details = Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('About me', style: text.titleLarge),
            const SizedBox(height: 8),
            const Text(Student.bio),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final s in Student.skills)
                  Chip(label: Text(s), visualDensity: VisualDensity.compact),
              ],
            ),
            const Divider(height: 24),
            Text('Contacts', style: text.titleLarge),
            contact(context, Icons.email, 'Email', Student.email),
            contact(context, Icons.phone, 'Phone', Student.phone),
            contact(context, Icons.code, 'GitHub', Student.github),
          ],
        ),
      ),
    );

    return Scaffold(
      body: SingleChildScrollView(
        child: Stack(
          children: [
            SizedBox(
              width: double.infinity,
              child: LayoutBuilder(
                builder: (context, box) {
                  if (box.maxWidth < 900) {
                    return Column(
                      children: [
                        const IdCard(),
                        Padding(
                          padding: const EdgeInsets.all(16),
                          child: details,
                        ),
                      ],
                    );
                  }
                  return Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(width: 340, child: IdCard()),
                      const SizedBox(width: 48),
                      Container(
                        width: 420,
                        padding: const EdgeInsets.only(top: 130),
                        child: ConstrainedBox(
                          constraints: const BoxConstraints(minHeight: 428),
                          child: details,
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),
            Positioned(
              top: 16,
              left: 16,
              child: Text('Student ID', style: text.titleLarge),
            ),
            Positioned(
              top: 8,
              right: 8,
              child: IconButton(
                tooltip: dark ? 'Use light mode' : 'Use dark mode',
                icon: Icon(dark ? Icons.light_mode : Icons.dark_mode),
                onPressed: onToggle,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

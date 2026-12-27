import 'package:flutter/material.dart';
import '../data/student.dart';
import '../widgets/id_card.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key, required this.dark, required this.onToggle});
  final bool dark;
  final VoidCallback onToggle;

  Widget contact(IconData icon, String label, String value) => ListTile(
        contentPadding: EdgeInsets.zero,
        leading: CircleAvatar(child: Icon(icon, size: 20)),
        title: SelectableText(value),
        subtitle: Text(label),
      );

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final details = Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('About me', style: text.titleLarge),
          const SizedBox(height: 8),
          const Text(Student.bio),
          const Divider(height: 32),
          Text('Contacts', style: text.titleLarge),
          contact(Icons.email, 'Email', Student.email),
          contact(Icons.phone, 'Phone', Student.phone),
          contact(Icons.code, 'GitHub', Student.github),
        ]),
      ),
    );

    return Scaffold(
      body: SingleChildScrollView(
        child: Stack(children: [
          SizedBox(
            width: double.infinity,
            child: LayoutBuilder(builder: (context, box) {
              if (box.maxWidth < 900) {
                return Column(children: [
                  const IdCard(),
                  Padding(padding: const EdgeInsets.all(16), child: details),
                ]);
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
            }),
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
        ]),
      ),
    );
  }
}
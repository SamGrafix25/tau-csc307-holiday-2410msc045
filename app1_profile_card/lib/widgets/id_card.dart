import 'dart:math';

import 'package:flutter/material.dart';

import '../data/student.dart';

const navy = Color(0xFF0B2A5B);
const orange = Color(0xFFF7941D);
const yellow = Color(0xFFFFD33D);
const sky = Color(0xFF5BD0E6);
const rowStyle = TextStyle(fontSize: 11, height: 1.2, color: Colors.black);

class IdCard extends StatelessWidget {
  const IdCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 340),
        child: MediaQuery.withNoTextScaling(
          child: FittedBox(
            child: SizedBox(
              width: 300,
              child: Column(
                children: [
                  Container(width: 26, height: 110, color: sky),
                  Container(
                    width: 36,
                    height: 24,
                    decoration: BoxDecoration(
                      color: const Color(0xFF8CB8DD),
                      borderRadius: BorderRadius.circular(5),
                    ),
                  ),
                  Container(
                    height: 420,
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: sky,
                      borderRadius: BorderRadius.circular(22),
                      boxShadow: const [
                        BoxShadow(
                          color: Colors.black38,
                          blurRadius: 14,
                          offset: Offset(0, 8),
                        ),
                      ],
                    ),
                    child: const FlipFace(),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    'Tap the card to flip it',
                    style: TextStyle(
                      fontSize: 12,
                      color: Theme.of(context).colorScheme.onSurface,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class FlipFace extends StatefulWidget {
  const FlipFace({super.key});

  @override
  State<FlipFace> createState() => _FlipFaceState();
}

class _FlipFaceState extends State<FlipFace> {
  bool showBack = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => setState(() => showBack = !showBack),
      child: TweenAnimationBuilder<double>(
        tween: Tween(end: showBack ? pi : 0),
        duration: const Duration(milliseconds: 500),
        builder: (context, angle, _) {
          final back = angle > pi / 2;
          return Transform(
            alignment: Alignment.center,
            transform: Matrix4.identity()
              ..setEntry(3, 2, 0.001)
              ..rotateY(back ? angle - pi : angle),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: back
                  ? const CardBack()
                  : const CustomPaint(
                      painter: CardBackground(),
                      child: CardContent(),
                    ),
            ),
          );
        },
      ),
    );
  }
}

class CardContent extends StatelessWidget {
  const CardContent({super.key});

  static const details = [
    ('Matric No', Student.matric),
    ('Dept', Student.department),
    ('Level', Student.level),
    ('Session', Student.session),
  ];

  Widget text(
    String value,
    double size, {
    Color color = Colors.black,
    bool bold = false,
    bool italic = false,
  }) => FittedBox(
    fit: BoxFit.scaleDown,
    child: Text(
      value,
      style: TextStyle(
        fontSize: size,
        height: 1.2,
        color: color,
        fontStyle: italic ? FontStyle.italic : FontStyle.normal,
        fontWeight: bold ? FontWeight.bold : FontWeight.w500,
      ),
    ),
  );

  @override
  Widget build(BuildContext context) {
    return SizedBox.expand(
      child: Stack(
        children: [
          Positioned(
            top: 12,
            left: 10,
            right: 10,
            child: Column(
              children: [
                text(Student.university, 28, color: Colors.white, bold: true),
                text('STUDENT IDENTITY CARD', 11, color: yellow, bold: true),
              ],
            ),
          ),
          Positioned(
            top: 74,
            left: 76,
            child: Container(
              width: 120,
              height: 120,
              padding: const EdgeInsets.all(4),
              decoration: const BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
              ),
              child: ClipOval(
                child: Image.asset(
                  'assets/photo.jpg',
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stack) =>
                      const Icon(Icons.person, size: 80, color: navy),
                ),
              ),
            ),
          ),
          Positioned(
            top: 122,
            left: 0,
            child: Container(
              color: orange,
              padding: const EdgeInsets.all(4),
              child: RotatedBox(
                quarterTurns: 3,
                child: text('ID CARD', 10, color: Colors.white, bold: true),
              ),
            ),
          ),
          Positioned(
            top: 200,
            left: 10,
            right: 10,
            child: text(Student.name, 22, color: navy, bold: true),
          ),
          Positioned(
            top: 248,
            left: 14,
            right: 14,
            child: Container(
              padding: const EdgeInsets.all(8),
              color: Colors.white,
              child: Column(
                children: [
                  for (final (label, value) in details)
                    SizedBox(
                      height: 18,
                      child: Row(
                        children: [
                          SizedBox(
                            width: 68,
                            child: Text(label, style: rowStyle),
                          ),
                          const Text(':  ', style: rowStyle),
                          Expanded(
                            child: Align(
                              alignment: Alignment.centerLeft,
                              child: text(value, 11, color: navy),
                            ),
                          ),
                        ],
                      ),
                    ),
                ],
              ),
            ),
          ),
          Positioned(
            top: 340,
            left: 18,
            child: Column(
              children: [
                text(Student.name, 14, color: navy, italic: true),
                text('Holder’s signature', 9),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class CardBack extends StatelessWidget {
  const CardBack({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: navy,
      width: double.infinity,
      height: double.infinity,
      padding: const EdgeInsets.all(20),
      child: const Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.school, size: 56, color: yellow),
          SizedBox(height: 16),
          Text(
            '${Student.university}\n${Student.department}\n'
            'Session ${Student.session}',
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.white, fontSize: 16, height: 1.8),
          ),
          SizedBox(height: 32),
          Text(
            'If found, please return to\n${Student.name}\n${Student.email}',
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.white70, fontSize: 12),
          ),
          SizedBox(height: 32),
          Text(
            'Class project, not an official ID',
            style: TextStyle(color: orange, fontSize: 10),
          ),
        ],
      ),
    );
  }
}

class CardBackground extends CustomPainter {
  const CardBackground();

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width, h = size.height;
    canvas.drawColor(const Color(0xFFF8F1EA), BlendMode.srcOver);

    for (final (shift, color) in [(14.0, orange), (7.0, yellow), (0.0, navy)]) {
      final top = Path()
        ..lineTo(w, 0)
        ..lineTo(w, 186 + shift)
        ..cubicTo(w * .65, 170 + shift, w * .65, 90 + shift, 0, 98 + shift)
        ..close();
      canvas.drawPath(top, Paint()..color = color);
    }

    for (final (shift, color) in [(0.0, orange), (6.0, navy)]) {
      final bottom = Path()
        ..moveTo(0, h - 20 + shift)
        ..quadraticBezierTo(w * .4, h + shift, w, h - 28 + shift)
        ..lineTo(w, h)
        ..lineTo(0, h)
        ..close();
      canvas.drawPath(bottom, Paint()..color = color);
    }
  }

  @override
  bool shouldRepaint(CardBackground oldDelegate) => false;
}

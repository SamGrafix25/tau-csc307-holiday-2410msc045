import 'package:flutter/material.dart';
import '../data/student.dart';

const navy = Color(0xFF0B2A5B);
const small = TextStyle(fontSize: 8, color: Colors.black54);

class IdCard extends StatelessWidget {
  const IdCard({super.key});

  Widget field(String label, String value) => Padding(
        padding: const EdgeInsets.only(bottom: 4),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(label,
              style: const TextStyle(fontSize: 9, color: Colors.black54)),
          Text(value,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                  fontSize: 13,
                  color: Colors.black,
                  fontWeight: FontWeight.w600)),
        ]),
      );

  @override
  Widget build(BuildContext context) {
    return MediaQuery.withNoTextScaling(
      child: FittedBox(
        child: Container(
          width: 380,
          height: 250,
          clipBehavior: Clip.antiAlias,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.black26),
          ),
          child: Column(children: [
            Container(
              height: 56,
              width: double.infinity,
              color: navy,
              alignment: Alignment.center,
              child: const Text('${Student.university}\nSTUDENT IDENTITY CARD',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: 13,
                      fontWeight: FontWeight.bold)),
            ),
            Container(height: 4, color: const Color(0xFFC9A227)),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Row(children: [
                  Container(
                    width: 96,
                    height: 120,
                    decoration:
                        BoxDecoration(border: Border.all(color: navy)),
                    child: Image.asset(
                      'assets/photo.jpg',
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stack) =>
                          const Icon(Icons.person, size: 72, color: navy),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        field('Name', Student.name),
                        field('Matric no.', Student.matric),
                        field('Department', Student.department),
                        field('Level', Student.level),
                      ],
                    ),
                  ),
                ]),
              ),
            ),
            const Padding(
              padding: EdgeInsets.fromLTRB(12, 0, 12, 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                      'Session ${Student.session}\nClass project, not an official ID',
                      style: small),
                  CustomPaint(size: Size(90, 24), painter: Stripes()),
                  Text('____________\nHolder’s signature',
                      textAlign: TextAlign.center, style: small),
                ],
              ),
            ),
          ]),
        ),
      ),
    );
  }
}

// Decorative only: this is not a scannable barcode.
class Stripes extends CustomPainter {
  const Stripes();

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = Colors.black;
    var x = 0.0;
    for (var i = 0; x < size.width; i++) {
      final w = 1.0 + (i * 7 % 3);
      canvas.drawRect(Rect.fromLTWH(x, 0, w, size.height), paint);
      x += w + 2;
    }
  }

  @override
  bool shouldRepaint(Stripes oldDelegate) => false;
}
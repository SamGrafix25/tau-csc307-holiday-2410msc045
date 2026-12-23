import 'package:app4_notes_app/models/note.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('note survives JSON and matches search', () {
    final note = Note(
      id: '1',
      title: 'Buy data',
      body: '',
      updatedAt: DateTime(2026),
    );
    final copy = Note.fromJson(note.toJson());
    expect(copy.title, 'Buy data');
    expect(copy.matches('DATA'), isTrue);
  });
}
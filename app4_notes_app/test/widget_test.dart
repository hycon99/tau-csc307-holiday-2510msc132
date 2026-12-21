import 'package:app4_notes_app/models/note.dart';
import 'package:app4_notes_app/services/notes_storage.dart';
import 'package:app4_notes_app/state/notes_controller.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() => SharedPreferences.setMockInitialValues({}));

  test('Note survives a JSON round trip', () {
    final note = Note(
      id: '1',
      title: 'Buy data',
      body: 'Before Friday',
      updatedAt: DateTime.fromMillisecondsSinceEpoch(1000),
      isTask: true,
    );
    final copy = Note.fromJson(note.toJson());
    expect(copy.title, 'Buy data');
    expect(copy.isTask, true);
    expect(copy.isDone, false);
  });

  test('notes persist across controller instances (app restart)', () async {
    final first = NotesController(NotesStorage());
    await first.add(title: 'Read chapter 4', body: 'Flutter', isTask: false);

    final second = NotesController(NotesStorage());
    await second.load();
    expect(second.visibleNotes.length, 1);
    expect(second.visibleNotes.first.title, 'Read chapter 4');
  });

  test('search filters by title and body', () async {
    final c = NotesController(NotesStorage());
    await c.add(title: 'Shopping', body: 'rice and beans', isTask: true);
    await c.add(title: 'Lecture', body: 'CSC 307 revision', isTask: false);

    c.setQuery('rice');
    expect(c.visibleNotes.length, 1);
    expect(c.visibleNotes.first.title, 'Shopping');

    c.setQuery('csc');
    expect(c.visibleNotes.first.title, 'Lecture');
  });

  test('edit and delete work', () async {
    final c = NotesController(NotesStorage());
    await c.add(title: 'Old title', body: '', isTask: false);
    final id = c.visibleNotes.first.id;

    await c.update(id, title: 'New title', body: 'x', isTask: true);
    expect(c.visibleNotes.first.title, 'New title');

    await c.delete(id);
    expect(c.visibleNotes, isEmpty);
  });
}

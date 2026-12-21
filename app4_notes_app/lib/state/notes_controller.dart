import 'package:flutter/foundation.dart';

import '../models/note.dart';
import '../services/notes_storage.dart';

enum NoteFilter { all, notes, tasks }

/// App state: the list of notes, the search text and the active filter.
/// Every change is saved to local storage.
class NotesController extends ChangeNotifier {
  NotesController(this._storage);

  final NotesStorage _storage;
  final List<Note> _notes = [];
  String _query = '';
  NoteFilter _filter = NoteFilter.all;

  String get query => _query;
  NoteFilter get filter => _filter;
  int get totalCount => _notes.length;

  /// Notes that match the search text and filter, newest first.
  List<Note> get visibleNotes {
    final q = _query.trim().toLowerCase();
    final result = _notes.where((n) {
      final filterOk = switch (_filter) {
        NoteFilter.all => true,
        NoteFilter.notes => !n.isTask,
        NoteFilter.tasks => n.isTask,
      };
      final searchOk = q.isEmpty ||
          n.title.toLowerCase().contains(q) ||
          n.body.toLowerCase().contains(q);
      return filterOk && searchOk;
    }).toList();
    result.sort((a, b) => b.updatedAt.compareTo(a.updatedAt));
    return result;
  }

  Future<void> load() async {
    _notes
      ..clear()
      ..addAll(await _storage.load());
    notifyListeners();
  }

  // ---- Create ----
  Future<void> add({
    required String title,
    required String body,
    required bool isTask,
  }) async {
    _notes.add(Note(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      title: title,
      body: body,
      isTask: isTask,
      updatedAt: DateTime.now(),
    ));
    await _commit();
  }

  // ---- Update ----
  Future<void> update(
    String id, {
    required String title,
    required String body,
    required bool isTask,
  }) async {
    final index = _notes.indexWhere((n) => n.id == id);
    if (index == -1) return;
    _notes[index] = _notes[index].copyWith(
      title: title,
      body: body,
      isTask: isTask,
      isDone: isTask ? _notes[index].isDone : false,
      updatedAt: DateTime.now(),
    );
    await _commit();
  }

  Future<void> toggleDone(String id) async {
    final index = _notes.indexWhere((n) => n.id == id);
    if (index == -1) return;
    _notes[index] = _notes[index].copyWith(isDone: !_notes[index].isDone);
    await _commit();
  }

  // ---- Delete ----
  Future<void> delete(String id) async {
    _notes.removeWhere((n) => n.id == id);
    await _commit();
  }

  // ---- Search / filter (not saved) ----
  void setQuery(String value) {
    _query = value;
    notifyListeners();
  }

  void setFilter(NoteFilter value) {
    _filter = value;
    notifyListeners();
  }

  Future<void> _commit() async {
    notifyListeners(); // update the screen first, then save
    await _storage.save(_notes);
  }
}

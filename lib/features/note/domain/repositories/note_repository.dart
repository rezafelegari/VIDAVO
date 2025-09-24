import 'package:vidavo/features/note/domain/entities/note.dart';

/// Note repo.
abstract class NoteRepository {
  /// Add note.
  Future<void> addNote(Note note);

  /// Get note.
  Future<List<Note>> getNotes();
}

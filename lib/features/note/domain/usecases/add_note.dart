import 'package:injectable/injectable.dart';
import 'package:vidavo/features/note/domain/entities/note.dart';
import 'package:vidavo/features/note/domain/repositories/note_repository.dart';

/// Add note.
@injectable
class AddNote {
  /// Constructor.
  AddNote(this.repository);

  /// Repo.
  final NoteRepository repository;

  /// Call.
  Future<void> call(Note note) async => repository.addNote(note);
}

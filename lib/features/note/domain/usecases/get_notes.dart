import 'package:injectable/injectable.dart';
import 'package:vidavo/features/note/domain/entities/note.dart';
import 'package:vidavo/features/note/domain/repositories/note_repository.dart';

/// Get notes.
@injectable
class GetNotes {
  /// Constructor.
  GetNotes(this.repository);

  /// Repo.
  final NoteRepository repository;

  /// Call.
  Future<List<Note>> call() async => repository.getNotes();
}

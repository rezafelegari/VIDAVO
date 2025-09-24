import 'package:injectable/injectable.dart';
import 'package:vidavo/features/note/data/datasources/local_data_source.dart';
import 'package:vidavo/features/note/domain/entities/note.dart';
import 'package:vidavo/features/note/domain/repositories/note_repository.dart';

/// NoteRepositoryImpl
@Singleton(as: NoteRepository)
class NoteRepositoryImpl implements NoteRepository {
  /// Constructor.
  NoteRepositoryImpl(this.localDataSource);

  /// Data source.
  final LocalDataSource localDataSource;

  @override
  Future<void> addNote(Note note) => localDataSource.saveNote(note);

  @override
  Future<List<Note>> getNotes() => localDataSource.getNotes();
}

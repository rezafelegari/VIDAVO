import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:vidavo/features/note/domain/entities/note.dart';
import 'package:vidavo/features/note/domain/usecases/usecases.dart';

part 'notes_event.dart';
part 'notes_state.dart';

/// Note bloc.
@injectable
class NotesBloc extends Bloc<NotesEvent, NotesState> {
  /// Constructor.
  NotesBloc(this._addNoteUsecase, this._getNotesUsecase)
    : super(NotesInitial()) {
    on<LoadNotesEvent>(_onLoadNotes);
    on<AddNoteEvent>(_onAddNote);
  }

  final AddNote _addNoteUsecase;
  final GetNotes _getNotesUsecase;

  Future<void> _onLoadNotes(
    LoadNotesEvent event,
    Emitter<NotesState> emit,
  ) async {
    emit(NotesLoading());
    final List<Note> notes = await _getNotesUsecase();
    emit(NotesLoaded(notes));
  }

  Future<void> _onAddNote(AddNoteEvent event, Emitter<NotesState> emit) async {
    await _addNoteUsecase(event.note);
    final List<Note> notes = await _getNotesUsecase();
    emit(NotesLoaded(notes));
  }
}

part of 'notes_bloc.dart';

/// Note event.
abstract class NotesEvent extends Equatable {
  /// Constructor.
  const NotesEvent();

  @override
  List<Object?> get props => <Object?>[];
}

/// Load notes event.
class LoadNotesEvent extends NotesEvent {}

/// Add note event.
class AddNoteEvent extends NotesEvent {
  /// Constructor.
  const AddNoteEvent(this.note);

  /// Note.
  final Note note;

  @override
  List<Object?> get props => <Object?>[note];
}

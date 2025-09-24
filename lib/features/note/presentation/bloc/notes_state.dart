part of 'notes_bloc.dart';

/// Note state.
abstract class NotesState extends Equatable {
  /// Constructor.
  const NotesState();

  @override
  List<Object?> get props => <Object?>[];
}

/// Initial.
class NotesInitial extends NotesState {}

/// Loading.
class NotesLoading extends NotesState {}

/// Loaded.
class NotesLoaded extends NotesState {
  /// Constructor.
  const NotesLoaded(this.notes);

  /// List of notes.
  final List<Note> notes;

  @override
  List<Object?> get props => <Object?>[notes];
}

/// Error.
class NotesError extends NotesState {
  /// Constructor.
  const NotesError(this.message);

  /// Messages.
  final String message;

  @override
  List<Object?> get props => <Object?>[message];
}

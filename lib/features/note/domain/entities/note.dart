import 'package:equatable/equatable.dart';

/// Note.
class Note extends Equatable {
  /// Constructor.
  const Note({required this.title, required this.message});

  /// Title.
  final String title;

  /// Message.
  final String message;

  @override
  List<Object?> get props => <Object?>[title, message];
}

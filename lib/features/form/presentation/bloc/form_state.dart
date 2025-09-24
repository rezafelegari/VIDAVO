part of 'form_bloc.dart';

/// FormState.
abstract class FormState {}

/// FormInitial.
class FormInitial extends FormState {}

/// Loading.
class FormLoading extends FormState {}

/// Loaded.
class FormLoaded extends FormState {
  /// Constructor.
  FormLoaded({required this.fields, required this.responses});

  /// Fields.
  final List<FormFieldEntity> fields;

  /// Responses.
  final List<FormResponseEntity> responses;
}

/// FormError.
class FormError extends FormState {
  /// Constructor.
  FormError(this.message);

  /// Message.
  final String message;
}

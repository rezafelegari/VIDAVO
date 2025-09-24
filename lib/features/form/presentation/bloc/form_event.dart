part of 'form_bloc.dart';

/// Form event.
abstract class FormEvent {}

/// LoadFormSchema.
class LoadFormSchema extends FormEvent {}

/// SaveFormResponse.
class SaveFormResponse extends FormEvent {
  /// Constructor.
  SaveFormResponse(this.fieldKey, this.value);

  /// FieldKey.
  final String fieldKey;

  /// Value.
  final String value;
}

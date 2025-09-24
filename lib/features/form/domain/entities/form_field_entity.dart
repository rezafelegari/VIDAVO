/// FormFieldEntity.
class FormFieldEntity {

  /// Constructor.
  FormFieldEntity({
    required this.key,
    required this.type,
    this.options,
  });
  /// Key.
  final String key;
  /// Type.
  final String type;
  /// Options.
  final List<String>? options;
}
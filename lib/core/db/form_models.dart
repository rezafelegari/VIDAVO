import 'package:isar/isar.dart';

part 'form_models.g.dart';

/// FormFieldSchema.
@collection
class FormFieldSchema {
  /// Id.
  Id id = Isar.autoIncrement;

  /// Key.
  late String key;

  /// Type.
  late String type;

  /// Options.
  List<String>? options;
}

/// FormResponse.
@collection
class FormResponse {
  /// Id.
  Id id = Isar.autoIncrement;

  /// FieldKey.
  late String fieldKey;

  /// Value.
  late String value;
}

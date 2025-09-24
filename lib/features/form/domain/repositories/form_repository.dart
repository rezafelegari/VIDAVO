import 'package:vidavo/features/form/domain/entities/entities.dart';

/// FormRepository.
abstract class FormRepository {
  /// Get Schema.
  Future<List<FormFieldEntity>> getSchema();

  /// Insert Schema.
  Future<void> insertSchema(List<FormFieldEntity> fields);

  /// Save response.
  Future<void> saveResponse(FormResponseEntity response);

  /// Fetch responses.
  Future<List<FormResponseEntity>> getResponses();
}

import 'package:injectable/injectable.dart';
import 'package:vidavo/core/db/form_models.dart';
import 'package:vidavo/features/form/data/datasources/datasources.dart';
import 'package:vidavo/features/form/domain/entities/entities.dart';
import 'package:vidavo/features/form/domain/repositories/repositories.dart';

/// FormRepositoryImpl.
@LazySingleton(as: FormRepository)
class FormRepositoryImpl implements FormRepository {
  /// Constructor.
  FormRepositoryImpl(this.localDataSource);

  /// FormLocalDataSource.
  final FormLocalDataSource localDataSource;

  @override
  Future<List<FormFieldEntity>> getSchema() async {
    final List<FormFieldSchema> schema = await localDataSource.getSchema();
    return schema
        .map(
          (FormFieldSchema f) =>
              FormFieldEntity(key: f.key, type: f.type, options: f.options),
        )
        .toList();
  }

  @override
  Future<void> insertSchema(List<FormFieldEntity> fields) async {
    final List<FormFieldSchema> models = fields
        .map(
          (FormFieldEntity f) => FormFieldSchema()
            ..key = f.key
            ..type = f.type
            ..options = f.options,
        )
        .toList();
    await localDataSource.insertSchema(models);
  }

  @override
  Future<void> saveResponse(FormResponseEntity response) async {
    final FormResponse model = FormResponse()
      ..fieldKey = response.fieldKey
      ..value = response.value;
    await localDataSource.saveResponse(model);
  }

  @override
  Future<List<FormResponseEntity>> getResponses() async {
    final List<FormResponse> responses = await localDataSource.getResponses();
    return responses
        .map(
          (FormResponse r) =>
              FormResponseEntity(fieldKey: r.fieldKey, value: r.value),
        )
        .toList();
  }
}

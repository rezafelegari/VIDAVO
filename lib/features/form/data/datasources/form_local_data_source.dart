import 'package:injectable/injectable.dart';
import 'package:isar/isar.dart';
import 'package:vidavo/core/core.dart';

/// FormLocalDataSource.
abstract class FormLocalDataSource {
  /// Get Schema.
  Future<List<FormFieldSchema>> getSchema();

  /// Insert Schema.
  Future<void> insertSchema(List<FormFieldSchema> fields);

  /// Save.
  Future<void> saveResponse(FormResponse response);

  /// Fetch.
  Future<List<FormResponse>> getResponses();
}

/// FormLocalDataSourceImpl.
@LazySingleton(as: FormLocalDataSource)
class FormLocalDataSourceImpl implements FormLocalDataSource {
  /// Constructor.
  FormLocalDataSourceImpl(this.isarService);

  /// IsarService.
  final IsarService isarService;

  @override
  Future<List<FormFieldSchema>> getSchema() async {
    final Isar isar = await isarService.db;
    return isar.formFieldSchemas.where().findAll();
  }

  @override
  Future<void> insertSchema(List<FormFieldSchema> fields) async {
    final Isar isar = await isarService.db;
    await isar.writeTxn(() async {
      await isar.formFieldSchemas.putAll(fields);
    });
  }

  @override
  Future<void> saveResponse(FormResponse response) async {
    final Isar isar = await isarService.db;
    await isar.writeTxn(() async {
      final FormResponse? existing = await isar.formResponses
          .filter()
          .fieldKeyEqualTo(response.fieldKey)
          .findFirst();
      if (existing != null) {
        existing.value = response.value;
        await isar.formResponses.put(existing);
      } else {
        await isar.formResponses.put(response);
      }
    });
  }

  @override
  Future<List<FormResponse>> getResponses() async {
    final Isar isar = await isarService.db;
    return isar.formResponses.where().findAll();
  }
}

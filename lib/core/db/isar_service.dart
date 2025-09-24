import 'dart:io';

import 'package:injectable/injectable.dart';
import 'package:isar/isar.dart';
import 'package:path_provider/path_provider.dart';
import 'form_models.dart';

/// IsarService class.
@lazySingleton
class IsarService {
  late final Future<Isar> _db = _openDB();

  /// Db.
  Future<Isar> get db => _db;

  Future<Isar> _openDB() async {
    final Directory dir = await getApplicationDocumentsDirectory();
    return Isar.open(<CollectionSchema<Object>>[
      FormFieldSchemaSchema,
      FormResponseSchema,
    ], directory: dir.path);
  }
}

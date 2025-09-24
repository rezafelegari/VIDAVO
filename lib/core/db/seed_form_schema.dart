import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:get_it/get_it.dart';
import 'package:isar/isar.dart';
import 'package:vidavo/core/core.dart';

/// seedFormSchema.
Future<void> seedFormSchema() async {
  final String jsonString = await rootBundle.loadString(
    'assets/form_schema.json',
  );
  final Map<String, dynamic> jsonData = json.decode(jsonString);
  final Isar isar = await GetIt.instance<IsarService>().db;
  final List<FormFieldSchema> schemaList = <FormFieldSchema>[];
  jsonData.forEach((String key, dynamic field) {
    schemaList.add(
      FormFieldSchema()
        ..key = key
        ..type = field['type']
        ..options = (field['options'] as List<dynamic>?)
            ?.map((dynamic e) => e.toString())
            .toList(),
    );
  });
  await isar.writeTxn(() async {
    await isar.formFieldSchemas.clear();
    await isar.formFieldSchemas.putAll(schemaList);
  });
}

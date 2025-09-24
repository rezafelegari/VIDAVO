import 'package:injectable/injectable.dart';
import 'package:vidavo/features/form/domain/entities/form_field_entity.dart';
import 'package:vidavo/features/form/domain/repositories/repositories.dart';

/// GetFormSchema.
@injectable
class GetFormSchema {
  /// Constructor.
  GetFormSchema(this.repository);

  /// Repository.
  final FormRepository repository;

  /// Call.
  Future<List<FormFieldEntity>> call() => repository.getSchema();
}

import 'package:injectable/injectable.dart';
import 'package:vidavo/features/form/domain/entities/form_response_entity.dart';
import 'package:vidavo/features/form/domain/repositories/form_repository.dart';

/// GetFormResponses.
@injectable
class GetFormResponses {

  /// Constructor.
  GetFormResponses(this.repository);
  /// FormRepository.
  final FormRepository repository;

  /// Call.
  Future<List<FormResponseEntity>> call() => repository.getResponses();
}

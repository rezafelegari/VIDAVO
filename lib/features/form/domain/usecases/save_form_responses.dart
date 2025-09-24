import 'package:injectable/injectable.dart';
import 'package:vidavo/features/form/domain/entities/form_response_entity.dart';
import 'package:vidavo/features/form/domain/repositories/form_repository.dart';

/// Save form response.
@injectable
class SaveFormResponses {
  /// Constructor.
  SaveFormResponses(this.repository);
  /// Repo.
  final FormRepository repository;

  /// Call.
  Future<void> call(FormResponseEntity response) =>
      repository.saveResponse(response);
}

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:vidavo/features/form/domain/entities/entities.dart';
import 'package:vidavo/features/form/domain/usecases/usecases.dart';

part 'form_event.dart';

part 'form_state.dart';

/// Form bloc.
@injectable
class FormBloc extends Bloc<FormEvent, FormState> {
  /// Constructor.
  FormBloc({
    required this.getFormSchema,
    required this.getFormResponses,
    required this.saveFormResponse,
  }) : super(FormInitial()) {
    on<LoadFormSchema>(_onLoadFormSchema);
    on<SaveFormResponse>(_onSaveFormResponse);
  }

  /// GetFormSchema.
  final GetFormSchema getFormSchema;

  /// GetFormResponses.
  final GetFormResponses getFormResponses;

  /// SaveFormResponses.
  final SaveFormResponses saveFormResponse;

  Future<void> _onLoadFormSchema(
    LoadFormSchema event,
    Emitter<FormState> emit,
  ) async {
    emit(FormLoading());
    try {
      final List<FormFieldEntity> fields = await getFormSchema();
      final List<FormResponseEntity> responses = await getFormResponses();
      emit(FormLoaded(fields: fields, responses: responses));
    } on Exception catch (e) {
      emit(FormError(e.toString()));
    }
  }

  Future<void> _onSaveFormResponse(
    SaveFormResponse event,
    Emitter<FormState> emit,
  ) async {
    if (state is FormLoaded) {
      final FormLoaded current = state as FormLoaded;

      final List<FormResponseEntity> updatedResponses =
          List<FormResponseEntity>.from(current.responses);

      final int index = updatedResponses.indexWhere(
        (FormResponseEntity r) => r.fieldKey == event.fieldKey,
      );

      if (index >= 0) {
        updatedResponses[index] = FormResponseEntity(
          fieldKey: event.fieldKey,
          value: event.value,
        );
      } else {
        updatedResponses.add(
          FormResponseEntity(fieldKey: event.fieldKey, value: event.value),
        );
      }

      emit(FormLoaded(fields: current.fields, responses: updatedResponses));
    }

    // persist to DB in the background
    await saveFormResponse(
      FormResponseEntity(fieldKey: event.fieldKey, value: event.value),
    );
  }
}

import 'package:flutter/material.dart' hide FormState;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:rxdart/rxdart.dart';
import 'package:vidavo/core/db/seed_form_schema.dart';
import 'package:vidavo/features/form/domain/entities/form_field_entity.dart';
import 'package:vidavo/features/form/domain/entities/form_response_entity.dart';
import 'package:vidavo/features/form/presentation/bloc/form_bloc.dart';
import 'package:vidavo/features/form/presentation/widgets/empty_form.dart';
import 'package:vidavo/features/form/presentation/widgets/form_field_factory.dart';

/// Form page.
class FormPage extends StatefulWidget {
  /// Constructor.
  const FormPage({super.key});

  @override
  State<FormPage> createState() => _FormPageState();
}

class _FormPageState extends State<FormPage> {
  final FormBloc _formBloc = GetIt.instance<FormBloc>();
  final BehaviorSubject<FormResponseEntity> _insertQuerySubject =
      BehaviorSubject<FormResponseEntity>();

  @override
  void initState() {
    _formBloc.add(LoadFormSchema());
    _insertQuerySubject.debounceTime(const Duration(milliseconds: 500)).listen((
      FormResponseEntity query,
    ) {
      _formBloc.add(SaveFormResponse(query.fieldKey, query.value));
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) => BlocProvider<FormBloc>.value(
    value: _formBloc,
    child: Scaffold(
      appBar: AppBar(
        title: const Text('Dynamic Form'),
        backgroundColor: const Color(0xFF005B79),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: BlocBuilder<FormBloc, FormState>(
        builder: (BuildContext context, FormState state) {
          if (state is FormLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is FormError) {
            return Center(child: Text('Error: ${state.message}'));
          } else if (state is FormLoaded) {
            if (state.fields.isEmpty) {
              return EmptyForm(
                onLoadPressed: () {
                  seedFormSchema().then((_) => _formBloc.add(LoadFormSchema()));
                },
              );
            } else {
              return ListView(
                padding: const EdgeInsets.all(16),
                children: state.fields.map((FormFieldEntity field) {
                  final FormResponseEntity response = state.responses
                      .firstWhere(
                        (FormResponseEntity r) => r.fieldKey == field.key,
                        orElse: () =>
                            FormResponseEntity(fieldKey: field.key, value: ''),
                      );

                  return FormFieldFactory(
                    field: field,
                    response: response,
                    onTextChanged: (String value) {
                      _insertQuerySubject.add(
                        FormResponseEntity(fieldKey: field.key, value: value),
                      );
                    },
                    onDatePicked: (DateTime date) {
                      _formBloc.add(
                        SaveFormResponse(field.key, date.toIso8601String()),
                      );
                    },
                    onRadioChanged: (String val) {
                      _formBloc.add(SaveFormResponse(field.key, val));
                    },
                  );
                }).toList(),
              );
            }
          }
          return const Center(child: Text('Load form...'));
        },
      ),
    ),
  );
}

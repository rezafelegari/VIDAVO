import 'package:flutter/material.dart';
import 'package:vidavo/features/form/domain/entities/entities.dart';
import 'package:vidavo/features/form/presentation/widgets/date_field.dart';
import 'package:vidavo/features/form/presentation/widgets/radio_field.dart';
import 'package:vidavo/features/form/presentation/widgets/text_field.dart';

/// FormFieldFactory.
class FormFieldFactory extends StatelessWidget {
  /// Constructor.
  const FormFieldFactory({
    required this.field,
    required this.response,
    super.key,
    this.onTextChanged,
    this.onDatePicked,
    this.onRadioChanged,
  });

  /// Field.
  final FormFieldEntity field;

  /// Response.
  final FormResponseEntity response;

  /// On text changed.
  final ValueChanged<String>? onTextChanged;

  /// On data picked.
  final ValueChanged<DateTime>? onDatePicked;

  /// On Radio changed.
  final ValueChanged<String>? onRadioChanged;

  @override
  Widget build(BuildContext context) {
    switch (field.type) {
      case 'text':
        return TextFieldWidget(
          field: field,
          response: response,
          onChanged: onTextChanged!,
        );
      case 'date':
        return DateFieldWidget(
          field: field,
          response: response,
          onDatePicked: onDatePicked!,
        );
      case 'radio':
        return RadioFieldWidget(
          field: field,
          response: response,
          onChanged: onRadioChanged!,
        );
      default:
        return const SizedBox.shrink();
    }
  }
}

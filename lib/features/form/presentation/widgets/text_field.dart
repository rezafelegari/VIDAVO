import 'package:flutter/material.dart';
import 'package:vidavo/features/form/domain/entities/entities.dart';
import 'package:vidavo/features/note/presentation/widgets/custom_text_form_field.dart';

/// TextFieldWidget.
class TextFieldWidget extends StatelessWidget {
  /// Constructor.
  const TextFieldWidget({
    required this.field,
    required this.response,
    required this.onChanged,
    super.key,
  });

  /// Field.
  final FormFieldEntity field;

  /// Response.
  final FormResponseEntity response;

  /// On changed.
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 16),
    child: CustomTextFormField(
      initialValue: response.value,
      label: field.key,
      onChanged: onChanged,
    ),
  );
}

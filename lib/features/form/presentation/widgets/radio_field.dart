import 'package:flutter/material.dart';
import 'package:vidavo/core/utils/string_extension.dart';
import 'package:vidavo/features/form/domain/entities/entities.dart';

/// RadioFieldWidget.
class RadioFieldWidget extends StatelessWidget {
  /// Constructor.
  const RadioFieldWidget({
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
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(
          field.key.toLabelCase(),
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        ...field.options!.map(
          (String option) => RadioListTile<String>(
            title: Text(option.toLabelCase()),
            value: option,
            groupValue: response.value,
            onChanged: (String? val) {
              if (val != null) {
                onChanged(val);
              }
            },
          ),
        ),
      ],
    ),
  );
}

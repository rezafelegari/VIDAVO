import 'package:flutter/material.dart';
import 'package:vidavo/core/utils/date_extension.dart';
import 'package:vidavo/core/utils/string_extension.dart';
import 'package:vidavo/features/form/domain/entities/entities.dart';

/// DateFieldWidget.
class DateFieldWidget extends StatelessWidget {
  /// Constructor.
  const DateFieldWidget({
    required this.field,
    required this.response,
    required this.onDatePicked,
    super.key,
  });

  /// Field.
  final FormFieldEntity field;

  /// Response.
  final FormResponseEntity response;

  /// On Date Picked.
  final ValueChanged<DateTime> onDatePicked;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 16),
    child: ListTile(
      title: Text('Select ${field.key.toLabelCase()}'),
      subtitle: Text(
        response.value.isEmpty
            ? 'YYYY/MM/DD'
            : DateTime.parse(response.value).toYyyyMmDd(),
      ),
      leading: const Icon(Icons.calendar_today),
      onTap: () async {
        final DateTime? picked = await showDatePicker(
          context: context,
          initialDate: DateTime.tryParse(response.value) ?? DateTime.now(),
          firstDate: DateTime(1900),
          lastDate: DateTime(2100),
        );
        if (picked != null) {
          onDatePicked(picked);
        }
      },
    ),
  );
}

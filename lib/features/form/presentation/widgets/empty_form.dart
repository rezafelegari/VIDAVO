import 'package:flutter/material.dart';

/// EmptyForm.
class EmptyForm extends StatelessWidget {
  /// Constructor.
  const EmptyForm({required this.onLoadPressed, super.key});

  /// On load pressed.
  final VoidCallback onLoadPressed;

  @override
  Widget build(BuildContext context) => Center(
    child: TextButton(
      style: TextButton.styleFrom(backgroundColor: Colors.black),
      onPressed: onLoadPressed,
      child: const Text(
        'Load the form for the first time',
        style: TextStyle(color: Colors.white),
      ),
    ),
  );
}

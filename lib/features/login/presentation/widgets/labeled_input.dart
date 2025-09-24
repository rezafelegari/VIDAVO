import 'package:flutter/material.dart';

/// LabeledInput.
class LabeledInput extends StatelessWidget {
  /// Constructor.
  const LabeledInput({
    required this.label,
    super.key,
    this.hintText,
    this.obscureText = false,
    this.keyboardType,
  });

  /// Label.
  final String label;

  /// Hint.
  final String? hintText;

  /// ObscureText.
  final bool obscureText;

  /// KeyboardType.
  final TextInputType? keyboardType;

  OutlineInputBorder get _border => OutlineInputBorder(
    borderRadius: BorderRadius.circular(20),
    borderSide: const BorderSide(color: Color(0xFF0E6075), width: 2),
  );

  @override
  Widget build(BuildContext context) => TextField(
    obscureText: obscureText,
    keyboardType: keyboardType,
    decoration: InputDecoration(
      hintText: hintText,
      labelText: label,
      floatingLabelBehavior: FloatingLabelBehavior.always,
      hintStyle: const TextStyle(
        color: Color(0xffB5B5B5),
        fontSize: 14,
        fontWeight: FontWeight.w500,
      ),
      labelStyle: const TextStyle(
        color: Color(0xFF005B79),
        fontSize: 14,
        fontWeight: FontWeight.w500,
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
      enabledBorder: _border,
      focusedBorder: _border.copyWith(
        borderSide: const BorderSide(color: Color(0xFF005B79), width: 2.2),
      ),
    ),
  );
}

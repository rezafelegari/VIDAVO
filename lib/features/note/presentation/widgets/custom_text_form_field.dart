import 'package:flutter/material.dart';

/// CustomTextFormField.
class CustomTextFormField extends StatelessWidget {
  /// Constructor.
  const CustomTextFormField({
    required this.label,
    super.key,
    this.hintText,
    this.obscureText = false,
    this.keyboardType,
    this.validator,
    this.controller,
    this.initialValue,
    this.onChanged,
  });

  /// Label.
  final String label;

  /// Hint.
  final String? hintText;

  /// ObscureText.
  final bool obscureText;

  /// KeyboardType.
  final TextInputType? keyboardType;

  /// Validator.
  final FormFieldValidator<String>? validator;

  /// Controller.
  final TextEditingController? controller;

  /// Initial value.
  final String? initialValue;

  /// On Changed.
  final ValueChanged<String>? onChanged;

  OutlineInputBorder get _border => OutlineInputBorder(
    borderRadius: BorderRadius.circular(20),
    borderSide: const BorderSide(color: Color(0xFF0E6075), width: 2),
  );

  @override
  Widget build(BuildContext context) => TextFormField(
    initialValue: initialValue,
    obscureText: obscureText,
    keyboardType: keyboardType,
    onChanged: onChanged,
    autovalidateMode: AutovalidateMode.onUserInteraction,
    validator: validator,
    controller: controller,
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
      border: _border,
      errorBorder: _border,
      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
      enabledBorder: _border,
      focusedBorder: _border.copyWith(
        borderSide: const BorderSide(color: Color(0xFF005B79), width: 2.2),
      ),
    ),
  );
}

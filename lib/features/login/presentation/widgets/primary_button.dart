import 'package:flutter/material.dart';

/// Primary button.
class PrimaryButton extends StatelessWidget {
  /// Constructor.
  const PrimaryButton({required this.text, super.key, this.onPressed});

  /// Text.
  final String text;

  /// On pressed.
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) => SizedBox(
    width: double.infinity,
    height: 60,
    child: ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xFF005B79),
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        elevation: 0,
      ),
      onPressed: onPressed ?? () {},
      child: Text(
        text,
        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
      ),
    ),
  );
}

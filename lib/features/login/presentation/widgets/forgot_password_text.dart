import 'package:flutter/material.dart';

/// ForgotPasswordText.
class ForgotPasswordText extends StatelessWidget {
  /// Constructor.
  const ForgotPasswordText({super.key});

  @override
  Widget build(BuildContext context) => TextButton(
    onPressed: () {},
    style: TextButton.styleFrom(foregroundColor: const Color(0xFF5E5B5B)),
    child: const Text(
      'Forgot you password?',
      style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
    ),
  );
}

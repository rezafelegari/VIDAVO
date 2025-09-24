import 'package:flutter/material.dart';

/// Welcome section.
class WelcomeSection extends StatelessWidget {
  /// Constructor.
  const WelcomeSection({super.key});

  @override
  Widget build(BuildContext context) => const Column(
    children: <Widget>[
      Text(
        'Welcome!',
        style: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.w500,
          color: Colors.black,
        ),
      ),
      SizedBox(height: 8),
      Text(
        'Login to your account',
        style: TextStyle(
          fontSize: 16,
          color: Color(0xFF5E5B5B),
          fontWeight: FontWeight.w500,
        ),
        textAlign: TextAlign.center,
      ),
      SizedBox(height: 12),
    ],
  );
}

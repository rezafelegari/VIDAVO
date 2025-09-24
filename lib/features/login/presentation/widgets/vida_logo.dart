import 'package:flutter/material.dart';

/// VidaLogo.
class VidaLogo extends StatelessWidget {
  /// Constructor.
  const VidaLogo({super.key});

  @override
  Widget build(BuildContext context) => Center(
    child: Image.asset(
      'assets/vida24_logo.png',
      height: 70,
      width: 150,
      fit: BoxFit.contain,
    ),
  );
}

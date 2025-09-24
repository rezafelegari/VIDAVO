import 'package:flutter/material.dart';
import 'package:vidavo/features/login/presentation/widgets/vida_logo.dart';

/// HeaderCurvedBackground.
class HeaderCurvedBackground extends StatelessWidget {
  /// Constructor.
  const HeaderCurvedBackground({super.key});

  @override
  Widget build(BuildContext context) => Align(
    alignment: Alignment.topCenter,
    child: Container(
      height: 200,
      width: double.infinity,
      decoration: const BoxDecoration(
        color: Color(0xFFD6EAF0), // pale blue
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(80), // only bottom-left is rounded
        ),
      ),
      child: const SafeArea(bottom: false, child: Center(child: VidaLogo())),
    ),
  );
}

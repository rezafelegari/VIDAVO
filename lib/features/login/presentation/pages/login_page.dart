import 'package:flutter/material.dart';
import 'package:vidavo/features/login/presentation/widgets/login_card.dart';
import 'package:vidavo/features/login/presentation/widgets/vida_logo.dart';

/// Login page.
class LoginPage extends StatelessWidget {
  /// Constructor.
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: const Color(0xFFD4E5ED),
    body: SafeArea(
      child: CustomScrollView(
        slivers: <Widget>[
          SliverToBoxAdapter(
            child: Container(
              height: 223,
              alignment: Alignment.center,
              child: const VidaLogo(),
            ),
          ),
          SliverFillRemaining(
            hasScrollBody: false,
            child: Container(
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(topLeft: Radius.circular(80)),
                boxShadow: <BoxShadow>[
                  BoxShadow(
                    color: Color(0x14000000),
                    blurRadius: 12,
                    offset: Offset(0, -2),
                  ),
                ],
              ),
              child: const SingleChildScrollView(child: LoginCard()),
            ),
          ),
        ],
      ),
    ),
  );
}

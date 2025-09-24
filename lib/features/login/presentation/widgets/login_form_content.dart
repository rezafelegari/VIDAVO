import 'package:flutter/material.dart';
import 'package:vidavo/features/login/presentation/widgets/widgets.dart';

/// LoginFormContent.
class LoginFormContent extends StatelessWidget {
  /// Constructor.
  const LoginFormContent({super.key});

  @override
  Widget build(BuildContext context) => const Column(
    children: <Widget>[
      WelcomeSection(),
      SizedBox(height: 24),
      LabeledInput(
        label: 'Username',
        hintText: 'Enter your username',
        keyboardType: TextInputType.emailAddress,
      ),
      SizedBox(height: 24),
      LabeledInput(
        label: 'Password',
        hintText: 'Enter your password',
        obscureText: true,
      ),
      SizedBox(height: 48),
      PrimaryButton(text: 'Sign in'),
      Align(alignment: Alignment.centerRight, child: ForgotPasswordText()),
    ],
  );
}

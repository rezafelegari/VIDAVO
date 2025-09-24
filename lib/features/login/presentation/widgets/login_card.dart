import 'package:flutter/material.dart';

import 'login_form_content.dart';

/// Login card.
class LoginCard extends StatelessWidget {
  /// Constructor.
  const LoginCard({super.key});

  @override
  Widget build(BuildContext context) => const Column(
    children: <Widget>[
      Padding(
        padding: EdgeInsets.fromLTRB(24, 48, 24, 24),
        child: LoginFormContent(),
      ),
    ],
  );
}

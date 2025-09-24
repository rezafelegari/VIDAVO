import 'package:flutter/material.dart';
import 'package:vidavo/features/form/presentation/pages/form_page.dart';
import 'package:vidavo/features/login/presentation/pages/login_page.dart';
import 'package:vidavo/features/login/presentation/widgets/primary_button.dart';
import 'package:vidavo/features/note/presentation/pages/notes_list_page.dart';

/// DashboardPage.
class DashboardPage extends StatefulWidget {
  /// Constructor.
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: const Text('Vida 24 code challenge'),
      backgroundColor: const Color(0xFF005B79),
      iconTheme: const IconThemeData(
        color: Colors.white, // change back button color here
      ),
    ),
    body: ListView(
      padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 16),
      children: <Widget>[
        PrimaryButton(
          text: 'First question',
          onPressed: () => Navigator.push(
            context,
            MaterialPageRoute<FormPage>(
              builder: (BuildContext context) => const FormPage(),
            ),
          ),
        ),
        const SizedBox(height: 24),
        PrimaryButton(
          text: 'Second question',
          onPressed: () => Navigator.push(
            context,
            MaterialPageRoute<LoginPage>(
              builder: (BuildContext context) => const LoginPage(),
            ),
          ),
        ),
        const SizedBox(height: 24),
        PrimaryButton(
          text: 'Third question',
          onPressed: () => Navigator.push(
            context,
            MaterialPageRoute<NotesListPage>(
              builder: (BuildContext context) => const NotesListPage(),
            ),
          ),
        ),
      ],
    ),
  );
}

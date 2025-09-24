import 'package:flutter/material.dart';
import 'package:vidavo/features/dashboard/presentation/pages/dashboard_page.dart';

/// VidaApp is the app's entry point for initializing the app's configs.
class VidaApp extends StatelessWidget {
  ///Creates an instance of [VidaApp].
  const VidaApp({super.key});

  static const String _applicationName = 'vidaApp';

  @override
  Widget build(BuildContext context) => MaterialApp(
    title: _applicationName,
    theme: ThemeData(
      colorScheme: ColorScheme.fromSeed(seedColor: Colors.blueAccent),
      iconTheme: const IconThemeData(color: Colors.grey),
      inputDecorationTheme: const InputDecorationTheme(
        border: InputBorder.none,
        enabledBorder: InputBorder.none,
        focusedBorder: InputBorder.none,
        hintStyle: TextStyle(color: Colors.grey, fontWeight: FontWeight.normal),
      ),
      appBarTheme: AppBarTheme(
        color: Theme.of(context).colorScheme.primary,
        titleTextStyle: const TextStyle(
          color: Colors.white, // Change text color
          fontSize: 20, // Change font size
        ),
      ),
      useMaterial3: true,
    ),
    home: const DashboardPage(),
  );
}

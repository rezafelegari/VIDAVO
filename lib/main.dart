import 'package:flutter/material.dart';
import 'package:vidavo/vida_app.dart';
import 'core/di/injector.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await configureDependencies();
  runApp(const VidaApp());
}

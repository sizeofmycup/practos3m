import 'package:flutter/material.dart';
import 'di.dart';
import 'exercises_page.dart';

void main() {
  setupDi();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(home: ExercisesPage());
  }
}

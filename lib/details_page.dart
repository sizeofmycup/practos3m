import 'package:flutter/material.dart';
import 'exercise.dart';

class DetailsPage extends StatelessWidget {
  final Exercise exercise;

  const DetailsPage({super.key, required this.exercise});

  @override
  Widget build(BuildContext context) {
    String text = exercise.instructions;
    if (text == '') {
      text = 'Описание недоступно';
    }

    return Scaffold(
      appBar: AppBar(title: Text(exercise.name)),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Мышца: ${exercise.muscle}'),
            Text('Сложность: ${exercise.difficulty}'),
            Text('Тип: ${exercise.type}'),
            const SizedBox(height: 16),
            Text(text),
          ],
        ),
      ),
    );
  }
}

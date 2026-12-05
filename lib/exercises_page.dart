import 'package:flutter/material.dart';
import 'details_page.dart';
import 'di.dart';
import 'exercise.dart';
import 'exercise_service.dart';

class ExercisesPage extends StatefulWidget {
  const ExercisesPage({super.key});

  @override
  State<ExercisesPage> createState() => _ExercisesPageState();
}

class _ExercisesPageState extends State<ExercisesPage> {
  final ExerciseService service = getIt<ExerciseService>();
  final TextEditingController controller = TextEditingController();

  final List<String> muscles = [
    'all',
    'abdominals',
    'biceps',
    'calves',
    'chest',
    'forearms',
    'glutes',
    'hamstrings',
    'lats',
    'lower_back',
    'middle_back',
    'quadriceps',
    'traps',
    'triceps',
  ];

  String muscle = 'all';
  List<Exercise> items = [];
  bool loading = false;
  String error = '';

  @override
  void initState() {
    super.initState();
    loadData();
  }

  Future<void> loadData() async {
    setState(() {
      loading = true;
      error = '';
    });

    try {
      List<Exercise> result =
          await service.getExercises(controller.text, muscle);
      items = result;
    } catch (e) {
      error = 'Не удалось загрузить данные';
    }

    setState(() {
      loading = false;
    });
  }

  Widget buildBody() {
    if (loading) {
      return const Center(child: CircularProgressIndicator());
    }
    if (error != '') {
      return Center(child: Text(error));
    }
    if (items.isEmpty) {
      return const Center(child: Text('Ничего не найдено'));
    }
    return ListView.builder(
      itemCount: items.length,
      itemBuilder: (context, index) {
        Exercise exercise = items[index];
        return ListTile(
          title: Text(exercise.name),
          subtitle: Text('${exercise.muscle}, ${exercise.difficulty}'),
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => DetailsPage(exercise: exercise),
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Упражнения')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              controller: controller,
              decoration: const InputDecoration(
                hintText: 'Название на английском',
                border: OutlineInputBorder(),
              ),
            ),
          ),
          DropdownButton<String>(
            value: muscle,
            items: muscles.map((m) {
              return DropdownMenuItem<String>(value: m, child: Text(m));
            }).toList(),
            onChanged: (value) {
              setState(() {
                muscle = value!;
              });
            },
          ),
          ElevatedButton(
            onPressed: loadData,
            child: const Text('Найти'),
          ),
          Expanded(child: buildBody()),
        ],
      ),
    );
  }
}

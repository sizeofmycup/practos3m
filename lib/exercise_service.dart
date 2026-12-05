import 'package:dio/dio.dart';
import 'exercise.dart';

class ExerciseService {
  final Dio dio;

  ExerciseService(this.dio);

  Future<List<Exercise>> getExercises(String name, String muscle) async {
    Map<String, dynamic> params = {};
    if (name != '') {
      params['name'] = name;
    }
    if (muscle != 'all') {
      params['muscle'] = muscle;
    }

    Response response = await dio.get('/exercises', queryParameters: params);

    List data = response.data;
    List<Exercise> result = [];
    for (var item in data) {
      result.add(Exercise.fromJson(item));
    }
    return result;
  }
}

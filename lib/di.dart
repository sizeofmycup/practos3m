import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';
import 'auth_interceptor.dart';
import 'exercise_service.dart';

final getIt = GetIt.instance;

const String apiKey = 'tCTOb7DL38nu4Epui4ftTgZkUIrqEzZP2VPiJXfH';

void setupDi() {
  Dio dio = Dio(BaseOptions(baseUrl: 'https://api.api-ninjas.com/v1'));
  dio.interceptors.add(AuthInterceptor(apiKey));
  dio.interceptors.add(PrettyDioLogger());

  getIt.registerSingleton<Dio>(dio);
  getIt.registerSingleton<ExerciseService>(ExerciseService(dio));
}

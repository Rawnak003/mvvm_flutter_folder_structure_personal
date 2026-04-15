import 'package:get_it/get_it.dart';
import 'package:dio/dio.dart';
import '../network/dio_client.dart';
import '../network/api_client.dart';

final di = GetIt.instance;

Future<void> initDependencies() async {
  // =========================
  // DIO + API CLIENT
  // =========================

  di.registerLazySingleton<Dio>(() {
    final dioClient = DioClient();
    final dio = dioClient.dio;
    return dio;
  });

  di.registerLazySingleton<ApiClient>(() => ApiClient(di<Dio>()));

  // =========================
  // REPOSITORIES
  // =========================

  // di.registerLazySingleton<AuthRepository>(() => AuthRepository(di<ApiClient>()),);

  // =========================
  // View_Models
  // =========================

  // di.registerFactory<AuthViewModel>(() => AuthViewModel(di<AuthRepository>()),);
}

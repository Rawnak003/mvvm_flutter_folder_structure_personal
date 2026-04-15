import 'package:dio/dio.dart';
import '../../app/config/app_configs.dart';
import 'interceptors/auth_interceptor.dart';
import 'interceptors/logging_interceptor.dart';
import 'interceptors/refresh_interceptor.dart';
import 'interceptors/retry_interceptor.dart';

class DioClient {
  late final Dio dio;

  DioClient() {
    dio = Dio(
      BaseOptions(
        baseUrl: AppConfigs.baseUrl,
        connectTimeout: Duration(seconds: AppConfigs.connectTimeout),
        receiveTimeout: Duration(seconds: AppConfigs.receiveTimeout),
        sendTimeout: Duration(seconds: AppConfigs.sendTimeout),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      ),
    );

    dio.interceptors.addAll([
      AuthInterceptor(),
      RetryInterceptor(dio: dio),
      RefreshInterceptor(dio: dio),
      LoggingInterceptor(),
    ]);
  }
}
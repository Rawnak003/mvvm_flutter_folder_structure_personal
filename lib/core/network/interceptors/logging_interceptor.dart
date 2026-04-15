import 'package:dio/dio.dart';
import '../../utils/logger.dart';

class LoggingInterceptor extends Interceptor {
  @override
  void onRequest(
      RequestOptions options,
      RequestInterceptorHandler handler,
      ) {
    Log.debug("➡️ ${options.method} ${options.path}");
    Log.debug("Headers: ${options.headers}");
    Log.debug("Data: ${options.data}");

    handler.next(options);
  }

  @override
  void onResponse(
      Response response,
      ResponseInterceptorHandler handler,
      ) {
    Log.info("✅ ${response.statusCode} ${response.requestOptions.path}");
    Log.debug("Response: ${response.data}");

    handler.next(response);
  }

  @override
  void onError(
      DioException err,
      ErrorInterceptorHandler handler,
      ) {
    Log.error("❌ ${err.requestOptions.path}");
    Log.error("Message: ${err.message}");
    Log.error("Data: ${err.response?.data}");

    handler.next(err);
  }
}
import 'dart:async';
import 'package:dio/dio.dart';

import '../../services/local/secure_storage_services.dart';

class RefreshInterceptor extends Interceptor {
  final Dio dio;

  bool _isRefreshing = false;
  final List<Completer<void>> _queue = [];

  RefreshInterceptor({required this.dio});

  @override
  Future<void> onError(
      DioException err,
      ErrorInterceptorHandler handler,
      ) async {
    if (err.response?.statusCode != 401) {
      return handler.next(err);
    }

    final request = err.requestOptions;

    // prevent infinite loop
    if (request.extra['retry'] == true) {
      return handler.next(err);
    }

    if (_isRefreshing) {
      // queue request
      final completer = Completer<void>();
      _queue.add(completer);

      await completer.future;

      final token = await SecureStorageService.read("token");

      request.headers['Authorization'] = 'Bearer $token';

      final response = await dio.fetch(request);
      return handler.resolve(response);
    }

    _isRefreshing = true;

    try {
      final newToken = await _refreshToken();

      // save new token
      await SecureStorageService.write("token", newToken);

      // release queued requests
      for (final c in _queue) {
        c.complete();
      }
      _queue.clear();

      // retry original request
      request.headers['Authorization'] = 'Bearer $newToken';
      request.extra['retry'] = true;

      final response = await dio.fetch(request);
      return handler.resolve(response);
    } catch (e) {
      // refresh failed → logout
      await SecureStorageService.delete("token");

      for (final c in _queue) {
        c.completeError(e);
      }
      _queue.clear();

      return handler.next(err);
    } finally {
      _isRefreshing = false;
    }
  }

  /// 🔁 CALL YOUR REFRESH API HERE
  Future<String> _refreshToken() async {
    final refreshToken =
    await SecureStorageService.read("refresh_token");

    final response = await dio.post(
      "/auth/refresh",
      data: {
        "refresh_token": refreshToken,
      },
      options: Options(
        headers: {
          "Authorization": null, // avoid old token
        },
      ),
    );

    return response.data["access_token"];
  }
}
import 'package:dio/dio.dart';

class ApiClient {
  final Dio _dio;

  ApiClient(this._dio);

  // =========================
  // GET
  // =========================

  Future<T> get<T>(
      String path, {
        Map<String, dynamic>? query,
      }) async {
    try {
      final response = await _dio.get(
        path,
        queryParameters: query,
      );
      return response.data as T;
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  // =========================
  // POST
  // =========================

  Future<T> post<T>(
      String path, {
        dynamic data,
        Map<String, dynamic>? query,
        bool isFormData = false,
      }) async {
    try {
      final response = await _dio.post(
        path,
        data: isFormData ? FormData.fromMap(data) : data,
        queryParameters: query,
      );
      return response.data as T;
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  // =========================
  // PUT
  // =========================

  Future<T> put<T>(
      String path, {
        dynamic data,
      }) async {
    try {
      final response = await _dio.put(path, data: data);
      return response.data as T;
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  // =========================
  // DELETE
  // =========================

  Future<T> delete<T>(
      String path, {
        dynamic data,
      }) async {
    try {
      final response = await _dio.delete(path, data: data);
      return response.data as T;
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  // =========================
  // PATCH
  // =========================

  Future<T> patch<T>(
      String path, {
        dynamic data,
      }) async {
    try {
      final response = await _dio.patch(path, data: data);
      return response.data as T;
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  // =========================
  // ERROR HANDLER
  // =========================

  Exception _handleError(DioException e) {
    final message =
        e.response?.data?['message'] ??
            e.message ??
            "Something went wrong";

    return Exception(message);
  }
}
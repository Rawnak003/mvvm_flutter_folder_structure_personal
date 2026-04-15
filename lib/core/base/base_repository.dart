import 'package:dio/dio.dart';
import '../errors/exceptions.dart';
import '../errors/failures.dart';

abstract class BaseRepository {
  Future<T> safeCall<T>(Future<T> Function() request) async {
    try {
      return await request();
    } on DioException catch (e) {
      throw ServerFailure(e.message ?? "Network error");
    } on ServerException {
      throw ServerFailure("Server error");
    } on CacheException {
      throw CacheFailure("Cache error");
    } catch (e) {
      throw ServerFailure("Unexpected error");
    }
  }
}
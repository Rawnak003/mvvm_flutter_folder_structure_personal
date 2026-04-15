import 'package:dio/dio.dart';
import 'exceptions.dart';
import 'failures.dart';
import 'error_messages.dart';

class ErrorHandler {
  static Failure handle(dynamic error) {
    if (error is DioException) {
      return _handleDioError(error);
    }

    if (error is AppException) {
      return _handleAppException(error);
    }

    return const UnknownFailure(ErrorMessages.unknown);
  }

  // =========================
  // DIO ERROR HANDLING
  // =========================
  static Failure _handleDioError(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.receiveTimeout:
      case DioExceptionType.sendTimeout:
        return const NetworkFailure(ErrorMessages.noInternet);

      case DioExceptionType.badResponse:
        final statusCode = error.response?.statusCode;

        switch (statusCode) {
          case 401:
            return const UnauthorizedFailure(ErrorMessages.unauthorized);

          case 404:
            return const NotFoundFailure(ErrorMessages.notFound);

          case 500:
          default:
            return const ServerFailure(ErrorMessages.serverError);
        }

      case DioExceptionType.cancel:
        return const UnknownFailure("Request cancelled");

      case DioExceptionType.unknown:
      default:
        return const NetworkFailure(ErrorMessages.noInternet);
    }
  }

  // =========================
  // CUSTOM EXCEPTION HANDLING
  // =========================
  static Failure _handleAppException(AppException exception) {
    if (exception is UnauthorizedException) {
      return const UnauthorizedFailure(ErrorMessages.unauthorized);
    }

    if (exception is NotFoundException) {
      return const NotFoundFailure(ErrorMessages.notFound);
    }

    if (exception is CacheException) {
      return const CacheFailure(ErrorMessages.cacheError);
    }

    if (exception is NetworkException) {
      return const NetworkFailure(ErrorMessages.noInternet);
    }

    if (exception is ServerException) {
      return const ServerFailure(ErrorMessages.serverError);
    }

    return const UnknownFailure(ErrorMessages.unknown);
  }
}
import 'package:equatable/equatable.dart';

abstract class Failure extends Equatable {
  final String message;
  final int? code;

  const Failure(this.message, {this.code});

  @override
  List<Object?> get props => [message, code];
}

// API failures
class ServerFailure extends Failure {
  const ServerFailure([super.message = "Server error", int? code])
      : super(code: code);
}

class UnauthorizedFailure extends Failure {
  const UnauthorizedFailure([super.message = "Unauthorized"])
      : super(code: 401);
}

class NotFoundFailure extends Failure {
  const NotFoundFailure([super.message = "Not found"])
      : super(code: 404);
}

// Local failures
class CacheFailure extends Failure {
  const CacheFailure([super.message = "Cache error"]);
}

// Network
class NetworkFailure extends Failure {
  const NetworkFailure([super.message = "No internet connection"]);
}

// Unknown
class UnknownFailure extends Failure {
  const UnknownFailure([super.message = "Something went wrong"]);
}
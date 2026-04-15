import 'package:equatable/equatable.dart';

abstract class BaseState extends Equatable {
  final bool isLoading;
  final bool success;
  final String? errorMessage;

  const BaseState({
    this.isLoading = false,
    this.success = false,
    this.errorMessage,
  });

  @override
  List<Object?> get props => [isLoading, success, errorMessage];
}
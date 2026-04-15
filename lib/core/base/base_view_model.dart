import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../errors/failures.dart';
import 'base_state.dart';

abstract class BaseViewModel<T extends BaseState>
    extends Notifier<T> {

  void onError(Failure failure) {}

  Future<void> run({
    required Future<T> Function() request,
    required T Function(T current) onLoading,
    required T Function(T current, T newState) onSuccess,
    required T Function(T current, String message) onErrorState,
  }) async {
    state = onLoading(state);

    try {
      final newState = await request();

      state = onSuccess(state, newState);
    } on Failure catch (f) {
      onError(f);
      state = onErrorState(state, f.message);
    } catch (e) {
      state = onErrorState(state, "Unexpected error");
    }
  }
}
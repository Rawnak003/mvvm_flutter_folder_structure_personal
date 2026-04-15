// core/mixins/lifecycle_mixin.dart

import 'package:flutter/widgets.dart';

mixin LifecycleMixin<T extends StatefulWidget>
on State<T>, WidgetsBindingObserver {
  bool _isInForeground = true;

  bool get isInForeground => _isInForeground;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    onInit();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    onDispose();
    super.dispose();
  }

  /// Called when widget initializes
  void onInit() {}

  /// Called when widget disposes
  void onDispose() {}

  /// Called when app lifecycle changes
  void onAppLifecycleChanged(AppLifecycleState state) {}

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    onAppLifecycleChanged(state);

    switch (state) {
      case AppLifecycleState.resumed:
        _isInForeground = true;
        onResumed();
        break;

      case AppLifecycleState.paused:
        _isInForeground = false;
        onPaused();
        break;

      case AppLifecycleState.inactive:
        onInactive();
        break;

      case AppLifecycleState.detached:
        onDetached();
        break;

      case AppLifecycleState.hidden:
        break;
    }
  }

  /// Override only what you need
  void onResumed() {}
  void onPaused() {}
  void onInactive() {}
  void onDetached() {}
}
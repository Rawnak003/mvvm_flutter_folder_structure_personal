import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'app/routes/route_configs.dart';
import 'core/services/connectivity_service.dart';
import 'core/services/local/cache_services.dart';
import 'core/services/local/shared_pref_services.dart';
import 'core/utils/logger.dart';
import 'app/routes/route_names.dart';

class MyApp extends ConsumerStatefulWidget {
  const MyApp({super.key});

  @override
  ConsumerState<MyApp> createState() => _MyAppState();
}

class _MyAppState extends ConsumerState<MyApp> with WidgetsBindingObserver {
  bool _isInitialized = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _initializeApp();
  }

  Future<void> _initializeApp() async {
    try {
      Log.info("🚀 Initializing App...");

      await SharedPrefService.init();
      await CacheService.init();
      await ConnectivityService.init();

      // Optional: preload critical data here
      // await _preloadUserSession();

      setState(() {
        _isInitialized = true;
      });

      Log.info("✅ App Initialized Successfully");
    } catch (e) {
      Log.error("❌ App Initialization Failed: $e");

      setState(() {
        _isInitialized = true;
      });
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    ConnectivityService.dispose();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    switch (state) {
      case AppLifecycleState.resumed:
        Log.info("🟢 App Resumed");
        break;
      case AppLifecycleState.paused:
        Log.info("🟡 App Paused");
        break;
      case AppLifecycleState.detached:
        Log.info("🔴 App Detached");
        break;
      default:
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    if (!_isInitialized) {
      return const MaterialApp(
        debugShowCheckedModeBanner: false,
        home: Scaffold(
          body: Center(child: CircularProgressIndicator()),
        ),
      );
    }

    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (_, child) {
        return ProviderScope(
          child: MaterialApp(
            debugShowCheckedModeBanner: false,

            initialRoute: RouteNames.splashScreen,
            onGenerateRoute: AppRoutes.onGenerateRoute,

            theme: ThemeData(
              useMaterial3: true,
              brightness: Brightness.light,
              fontFamily: 'Roboto',
            ),

            darkTheme: ThemeData(
              useMaterial3: true,
              brightness: Brightness.dark,
              fontFamily: 'Roboto',
            ),

            themeMode: ThemeMode.system,
          ),
        );
      },
    );
  }
}
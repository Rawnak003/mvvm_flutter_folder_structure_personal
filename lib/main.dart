import 'package:flutter/material.dart';

import 'app.dart';
import 'core/di/injector.dart';
import 'core/services/connectivity_service.dart';
import 'core/services/local/cache_services.dart';
import 'core/services/local/shared_pref_services.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await initDependencies();

  await SharedPrefService.init();
  await CacheService.init();
  await ConnectivityService.init();

  runApp(const MyApp());
}
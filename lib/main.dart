import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:workmanager/workmanager.dart';

import 'helpers/background_service.dart';
import 'pages/navigation_page.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize WorkManager only on Android/iOS
  if (!kIsWeb) {
    await Workmanager().initialize(
      callbackDispatcher,
      isInDebugMode: true,
    );

    await Workmanager().registerPeriodicTask(
      "newsUpdate",
      "fetchNews",
      frequency: const Duration(hours: 1),
    );
  }

  runApp(const PersonalizedNewsApp());
}

class PersonalizedNewsApp extends StatelessWidget {
  const PersonalizedNewsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Personalized News",
      theme: ThemeData(
        colorSchemeSeed: Colors.blue,
        useMaterial3: true,
      ),
      home: const NavigationPage(),
    );
  }
}
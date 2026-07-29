import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'core/database/app_database.dart';
import 'app/app.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

 // await AppDatabase.initialize();

  runApp(
    const ProviderScope(
      child: SmartAnomalyManagerApp(),
    ),
  );
}
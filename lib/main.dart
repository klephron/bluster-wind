import 'package:bluster_mobile/core/utils/sp_storage.dart';
import 'package:flutter/material.dart';
import 'package:logging/logging.dart';
import 'package:bluster_mobile/app/main_app.dart';

void main() async  {
  _setupLogging();
  WidgetsFlutterBinding.ensureInitialized();
  await SharedPreferencesStorage.init();
  runApp(const MainApp());
}

void _setupLogging() {
  Logger.root.level = Level.ALL;
  Logger.root.onRecord.listen((rec) {
    debugPrint('${rec.level.name}: ${rec.time}: ${rec.message}');
  });
}
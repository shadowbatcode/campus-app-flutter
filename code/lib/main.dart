import 'package:flutter/material.dart';
import 'MyApp.dart';

import 'utils/storage.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await LocalStorage.instance.initialize();
  runApp(const MyApp());
}

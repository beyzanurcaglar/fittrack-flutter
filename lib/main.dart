import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'app.dart';
import 'data/storage.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  final storage = Storage(
    profileBox: await Hive.openBox('information'),
    dailyBox: await Hive.openBox('daily'),
  );
  runApp(FitTrackApp(storage: storage));
}

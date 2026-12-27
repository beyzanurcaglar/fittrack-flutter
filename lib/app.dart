import 'package:flutter/material.dart';

import 'data/storage.dart';
import 'screens/main_shell.dart';
import 'screens/welcome_screen.dart';

class FitTrackApp extends StatelessWidget {
  const FitTrackApp({super.key, required this.storage});

  final Storage storage;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'FitTrack',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.lightGreen),
        inputDecorationTheme: const InputDecorationTheme(
          border: OutlineInputBorder(),
        ),
      ),
      home: storage.profile == null
          ? WelcomeScreen(storage: storage)
          : MainShell(storage: storage),
    );
  }
}

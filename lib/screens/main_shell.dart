import 'package:flutter/material.dart';

import '../data/storage.dart';
import 'home_screen.dart';
import 'profile_screen.dart';
import 'steps_screen.dart';

/// Bottom navigation with the three main tabs.
class MainShell extends StatefulWidget {
  const MainShell({super.key, required this.storage});

  final Storage storage;

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _tab = 0;

  @override
  Widget build(BuildContext context) {
    final storage = widget.storage;
    return Scaffold(
      body: switch (_tab) {
        0 => HomeScreen(storage: storage),
        1 => StepsScreen(storage: storage),
        _ => ProfileScreen(storage: storage),
      },
      bottomNavigationBar: NavigationBar(
        selectedIndex: _tab,
        onDestinationSelected: (tab) => setState(() => _tab = tab),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home), label: 'Home'),
          NavigationDestination(icon: Icon(Icons.bar_chart), label: 'Steps'),
          NavigationDestination(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}

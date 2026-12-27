import 'package:flutter/material.dart';

import '../data/storage.dart';
import '../widgets/profile_form.dart';
import 'main_shell.dart';

/// Collects the user's details on first launch.
class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key, required this.storage});

  final Storage storage;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Center(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(24),
                  child: Image.asset('assets/images/logo.jpg', height: 160),
                ),
              ),
              const SizedBox(height: 16),
              Text(
                "Welcome to FitTrack!",
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              const SizedBox(height: 24),
              ProfileForm(
                submitLabel: 'Get started',
                onSubmit: (profile) async {
                  await storage.saveProfile(profile);
                  if (!context.mounted) return;
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (context) => MainShell(storage: storage),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

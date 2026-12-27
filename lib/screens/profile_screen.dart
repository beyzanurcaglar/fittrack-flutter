import 'package:flutter/material.dart';

import '../data/storage.dart';
import '../widgets/health_summary.dart';
import '../widgets/profile_form.dart';
import 'welcome_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key, required this.storage});

  final Storage storage;

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool _editing = false;

  Future<void> _signOut() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Sign out?'),
        content: const Text(
          'Your profile and all records will be deleted from this device.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Delete and sign out'),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;

    // Leave this screen first so nothing tries to read the deleted profile.
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(
        builder: (context) => WelcomeScreen(storage: widget.storage),
      ),
      (route) => false,
    );
    await widget.storage.clearAll();
  }

  @override
  Widget build(BuildContext context) {
    final storage = widget.storage;
    final profile = storage.profile;
    if (profile == null) return const SizedBox.shrink();
    final text = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Profile'), centerTitle: true),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: _editing
            ? [
                ProfileForm(
                  initial: profile,
                  submitLabel: 'Save changes',
                  onSubmit: (updated) async {
                    await storage.saveProfile(updated);
                    if (mounted) setState(() => _editing = false);
                  },
                ),
                TextButton(
                  onPressed: () => setState(() => _editing = false),
                  child: const Text('Cancel'),
                ),
              ]
            : [
                const Icon(Icons.account_circle, size: 96),
                Text(
                  profile.name,
                  textAlign: TextAlign.center,
                  style: text.headlineSmall,
                ),
                Text(
                  '${profile.age} years, ${profile.heightCm.round()} cm, '
                  '${profile.weightKg.toStringAsFixed(1)} kg\n'
                  '${profile.activity.label}',
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 16),
                HealthSummary(profile: profile),
                const SizedBox(height: 16),
                FilledButton.icon(
                  onPressed: () => setState(() => _editing = true),
                  icon: const Icon(Icons.edit),
                  label: const Text('Edit'),
                ),
                const SizedBox(height: 8),
                OutlinedButton.icon(
                  onPressed: _signOut,
                  icon: const Icon(Icons.logout),
                  label: const Text('Sign out'),
                ),
              ],
      ),
    );
  }
}

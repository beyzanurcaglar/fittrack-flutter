import 'package:flutter/material.dart';

import '../data/storage.dart';
import '../models/exercise.dart';
import '../widgets/number_dialog.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key, required this.storage});

  static const _glassLitres = 0.2;

  final Storage storage;

  Future<void> _addSteps(BuildContext context) async {
    final steps = await askNumber(
      context,
      title: 'Add steps',
      label: 'Number of steps',
      max: 100000,
    );
    if (steps != null) await storage.addSteps(steps);
  }

  Future<void> _setMinutes(BuildContext context, Exercise exercise) async {
    final minutes = await askNumber(
      context,
      title: exercise.label,
      label: 'Total time today (min)',
      max: 1440,
    );
    if (minutes != null) await storage.setMinutes(exercise, minutes);
  }

  @override
  Widget build(BuildContext context) {
    final profile = storage.profile!;
    final text = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: const Text('FitTrack'), centerTitle: true),
      body: ListenableBuilder(
        listenable: storage.dailyChanges,
        builder: (context, _) {
          final goal = profile.dailyWaterLitres;
          final water = storage.waterToday;
          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Text('Hello, ${profile.name}', style: text.headlineMedium),
              const SizedBox(height: 24),
              Text('Activities', style: text.titleMedium),
              const SizedBox(height: 8),
              SizedBox(
                height: 120,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: Exercise.values.length,
                  separatorBuilder: (_, _) => const SizedBox(width: 12),
                  itemBuilder: (context, index) {
                    final exercise = Exercise.values[index];
                    return _ExerciseCard(
                      exercise: exercise,
                      minutes: storage.minutesToday(exercise),
                      onTap: () => _setMinutes(context, exercise),
                    );
                  },
                ),
              ),
              const SizedBox(height: 16),
              _DailyCard(
                icon: Icons.local_fire_department,
                color: Colors.deepOrange,
                title: 'Calories burned by exercise',
                value: '${storage.exerciseCaloriesToday.round()} kcal',
              ),
              _DailyCard(
                icon: Icons.directions_walk,
                color: Colors.green,
                title: 'Steps today',
                value: '${storage.stepsOn(storage.now())}',
                action: IconButton.filledTonal(
                  onPressed: () => _addSteps(context),
                  tooltip: 'Add steps',
                  icon: const Icon(Icons.add),
                ),
              ),
              _DailyCard(
                icon: Icons.water_drop,
                color: Colors.blue,
                title: 'Water today',
                value:
                    '${water.toStringAsFixed(1)} / '
                    '${goal.toStringAsFixed(1)} L',
                progress: (water / goal).clamp(0, 1),
                action: IconButton.filledTonal(
                  onPressed: () => storage.addWater(_glassLitres),
                  tooltip: 'Add a glass of water (0.2 L)',
                  icon: const Icon(Icons.add),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _ExerciseCard extends StatelessWidget {
  const _ExerciseCard({
    required this.exercise,
    required this.minutes,
    required this.onTap,
  });

  final Exercise exercise;
  final int minutes;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: Material(
        child: Ink.image(
          image: AssetImage(exercise.image),
          width: 180,
          fit: BoxFit.cover,
          child: InkWell(
            onTap: onTap,
            child: Container(
              alignment: Alignment.bottomLeft,
              padding: const EdgeInsets.all(12),
              // Darkens the photo so the text stays readable.
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Colors.transparent, Colors.black87],
                ),
              ),
              child: Text(
                '${exercise.label}\n'
                '${minutes > 0 ? 'Today: $minutes min' : '${exercise.caloriesPerHour} kcal / hour'}',
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _DailyCard extends StatelessWidget {
  const _DailyCard({
    required this.icon,
    required this.color,
    required this.title,
    required this.value,
    this.progress,
    this.action,
  });

  final IconData icon;
  final Color color;
  final String title;
  final String value;
  final double? progress;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          spacing: 16,
          children: [
            Icon(icon, color: color, size: 36),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title),
                  Text(value, style: Theme.of(context).textTheme.headlineSmall),
                  if (progress != null)
                    Padding(
                      padding: const EdgeInsets.only(top: 8),
                      child: LinearProgressIndicator(
                        value: progress,
                        color: color,
                        minHeight: 8,
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                ],
              ),
            ),
            ?action,
          ],
        ),
      ),
    );
  }
}

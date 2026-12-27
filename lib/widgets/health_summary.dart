import 'package:flutter/material.dart';

import '../models/profile.dart';

/// Health values calculated from the profile.
class HealthSummary extends StatelessWidget {
  const HealthSummary({super.key, required this.profile});

  final Profile profile;

  @override
  Widget build(BuildContext context) {
    final rows = {
      'Body mass index': profile.bodyMassIndex.toStringAsFixed(1),
      'Healthy weight range':
          '${profile.idealWeightMin.toStringAsFixed(1)} - '
          '${profile.idealWeightMax.toStringAsFixed(1)} kg',
      'Daily calorie needs': '${profile.dailyCalories.round()} kcal',
      'Daily water needs': '${profile.dailyWaterLitres.toStringAsFixed(1)} L',
    };
    return Card(
      child: Column(
        children: [
          for (final MapEntry(:key, :value) in rows.entries)
            ListTile(
              title: Text(key),
              trailing: Text(
                value,
                style: Theme.of(context).textTheme.titleMedium,
              ),
            ),
        ],
      ),
    );
  }
}

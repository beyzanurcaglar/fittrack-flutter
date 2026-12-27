import 'dart:math';

import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

import '../data/storage.dart';
import '../utils/dates.dart';

/// This week's step chart and today's summary.
class StepsScreen extends StatelessWidget {
  const StepsScreen({super.key, required this.storage});

  final Storage storage;

  @override
  Widget build(BuildContext context) {
    final today = storage.now();
    final steps = [for (final day in weekOf(today)) storage.stepsOn(day)];
    final todaySteps = storage.stepsOn(today);
    final text = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Weekly steps'), centerTitle: true),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            formatDate(today),
            textAlign: TextAlign.center,
            style: text.titleMedium,
          ),
          const SizedBox(height: 24),
          SizedBox(height: 320, child: _WeekChart(steps: steps)),
          const SizedBox(height: 24),
          Row(
            children: [
              _Stat(
                icon: Icons.directions_walk,
                label: 'Walked today',
                value:
                    '${(todaySteps * Storage.kmPerStep).toStringAsFixed(2)} km',
              ),
              _Stat(
                icon: Icons.local_fire_department,
                label: 'Burned by walking',
                value: '${(todaySteps * Storage.caloriesPerStep).round()} kcal',
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _WeekChart extends StatelessWidget {
  const _WeekChart({required this.steps});

  final List<int> steps;

  @override
  Widget build(BuildContext context) {
    // The axis reaches at least 10,000, or the next full interval above the maximum.
    final maxSteps = max(10000, steps.reduce(max));
    final interval = maxSteps <= 20000
        ? 5000
        : (maxSteps / 20000).ceil() * 5000;
    final maxY = (maxSteps / interval).ceil() * interval;
    final hidden = AxisTitles();

    return BarChart(
      BarChartData(
        maxY: maxY.toDouble(),
        borderData: FlBorderData(show: false),
        gridData: FlGridData(
          drawVerticalLine: false,
          horizontalInterval: interval.toDouble(),
        ),
        titlesData: FlTitlesData(
          topTitles: hidden,
          rightTitles: hidden,
          leftTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              reservedSize: 52,
              interval: interval.toDouble(),
              getTitlesWidget: (value, _) => Text('${value.toInt()}'),
            ),
          ),
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              reservedSize: 28,
              getTitlesWidget: (value, _) => Padding(
                padding: const EdgeInsets.only(top: 6),
                child: Text(shortDays[value.toInt()]),
              ),
            ),
          ),
        ),
        barGroups: [
          for (final (index, count) in steps.indexed)
            BarChartGroupData(
              x: index,
              barRods: [
                BarChartRodData(
                  toY: count.toDouble(),
                  color: Theme.of(context).colorScheme.primary,
                  width: 24,
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(4),
                  ),
                ),
              ],
            ),
        ],
      ),
    );
  }
}

class _Stat extends StatelessWidget {
  const _Stat({required this.icon, required this.label, required this.value});

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Icon(icon, color: Colors.deepOrange, size: 36),
              Text(value, style: Theme.of(context).textTheme.titleLarge),
              Text(label),
            ],
          ),
        ),
      ),
    );
  }
}

import 'package:fittrack/models/exercise.dart';
import 'package:fittrack/models/profile.dart';
import 'package:fittrack/utils/dates.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const profile = Profile(
    name: 'Alex',
    age: 22,
    heightCm: 165,
    weightKg: 60,
    gender: Gender.female,
    activity: ActivityLevel.medium,
  );

  test('calculates health values', () {
    expect(profile.bodyMassIndex, closeTo(22.04, 0.01));
    expect(profile.idealWeightMin, closeTo(50.37, 0.01));
    expect(profile.idealWeightMax, closeTo(67.79, 0.01));
    expect(profile.basalMetabolicRate, closeTo(1424.6, 0.01));
    expect(profile.dailyCalories, closeTo(2208.13, 0.01));
    expect(profile.dailyWaterLitres, closeTo(1.98, 0.001));
  });

  test('exercise calories match the hourly rate', () {
    expect(Exercise.running.caloriesFor(60), 460);
    expect(Exercise.cardio.caloriesFor(30), 330);
  });

  test('week runs from Monday to Sunday', () {
    final week = weekOf(DateTime(2026, 12, 27)); // Sunday
    expect(week.first, DateTime(2026, 12, 21));
    expect(week.last, DateTime(2026, 12, 27));
    expect(weekOf(DateTime(2027, 1, 1)).first, DateTime(2026, 12, 28));
  });

  test('formats dates', () {
    expect(dateKey(DateTime(2026, 1, 5)), '20260105');
    expect(formatDate(DateTime(2026, 12, 27)), 'Sunday, 27 December');
  });
}

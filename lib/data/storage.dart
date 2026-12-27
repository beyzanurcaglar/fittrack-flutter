import 'package:flutter/foundation.dart';
import 'package:hive_flutter/hive_flutter.dart';

import '../models/exercise.dart';
import '../models/profile.dart';
import '../utils/dates.dart';

/// Stores data on the device. Screens use this class instead of Hive directly.
class Storage {
  Storage({
    required Box profileBox,
    required Box dailyBox,
    DateTime Function()? now,
  }) : _profile = profileBox,
       _daily = dailyBox,
       now = now ?? DateTime.now;

  static const kmPerStep = 0.0008;
  static const caloriesPerStep = 0.04;

  final Box _profile;
  final Box _daily;
  final DateTime Function() now;

  /// Notifies when any daily record changes.
  Listenable get dailyChanges => _daily.listenable();

  Profile? get profile {
    if (!_profile.containsKey('activityLevel')) return null;
    return Profile(
      name: _profile.get('name') as String,
      age: _profile.get('age') as int,
      heightCm: _profile.get('height') as double,
      weightKg: _profile.get('weight') as double,
      gender: Gender.values.byName(_profile.get('genderName') as String),
      activity: ActivityLevel.values.byName(
        _profile.get('activityLevel') as String,
      ),
    );
  }

  Future<void> saveProfile(Profile p) => _profile.putAll({
    'name': p.name,
    'age': p.age,
    'height': p.heightCm,
    'weight': p.weightKg,
    'genderName': p.gender.name,
    'activityLevel': p.activity.name,
  });

  int stepsOn(DateTime day) =>
      _daily.get('steps-${dateKey(day)}', defaultValue: 0) as int;

  Future<void> addSteps(int steps) =>
      _daily.put('steps-${dateKey(now())}', stepsOn(now()) + steps);

  double get waterToday =>
      _daily.get('water-${dateKey(now())}', defaultValue: 0.0) as double;

  Future<void> addWater(double litres) =>
      _daily.put('water-${dateKey(now())}', waterToday + litres);

  int minutesToday(Exercise exercise) =>
      _daily.get('${exercise.name}-${dateKey(now())}', defaultValue: 0) as int;

  Future<void> setMinutes(Exercise exercise, int minutes) =>
      _daily.put('${exercise.name}-${dateKey(now())}', minutes);

  double get exerciseCaloriesToday => Exercise.values.fold(
    0,
    (total, exercise) => total + exercise.caloriesFor(minutesToday(exercise)),
  );

  Future<void> clearAll() async {
    await _profile.clear();
    await _daily.clear();
  }
}

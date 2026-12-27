enum Gender {
  female('Female'),
  male('Male');

  const Gender(this.label);
  final String label;
}

enum ActivityLevel {
  high('Very active', 1.75),
  medium('Moderately active', 1.55),
  low('Lightly active', 1.2);

  const ActivityLevel(this.label, this.multiplier);
  final String label;
  final double multiplier;
}

/// The user's details and the health values calculated from them.
class Profile {
  const Profile({
    required this.name,
    required this.age,
    required this.heightCm,
    required this.weightKg,
    required this.gender,
    required this.activity,
  });

  final String name;
  final int age;
  final double heightCm;
  final double weightKg;
  final Gender gender;
  final ActivityLevel activity;

  double get _heightSquared => (heightCm / 100) * (heightCm / 100);

  /// Body mass index.
  double get bodyMassIndex => weightKg / _heightSquared;

  double get idealWeightMin => 18.5 * _heightSquared;
  double get idealWeightMax => 24.9 * _heightSquared;

  /// Basal metabolic rate (Harris-Benedict).
  double get basalMetabolicRate => switch (gender) {
    Gender.female => 655 + 9.6 * weightKg + 1.8 * heightCm - 4.7 * age,
    Gender.male => 66 + 13.7 * weightKg + 5 * heightCm - 6.8 * age,
  };

  /// Daily calorie needs.
  double get dailyCalories => basalMetabolicRate * activity.multiplier;

  /// Daily water needs in litres.
  double get dailyWaterLitres => weightKg * 0.033;
}

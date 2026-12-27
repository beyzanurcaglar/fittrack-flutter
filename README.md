# FitTrack

A health and fitness app built with Flutter. Track your steps, water intake and exercise, and see your daily calorie and water needs. All data stays on the device; no account or internet connection is required.

> This is the updated version of a team project developed with Azra Dinler for our Mobile Programming course.

| Home | Weekly steps | Profile |
| :---: | :---: | :---: |
| <img src="docs/screenshots/home.png" width="240" alt="Home screen with activities, calories, steps and water"> | <img src="docs/screenshots/steps.png" width="240" alt="Weekly step chart"> | <img src="docs/screenshots/profile.png" width="240" alt="Profile screen with health values"> |

## Features

- **Exercise:** log minutes of tennis, cardio, running, volleyball, football or cycling and see the calories burned
- **Water:** track your intake against a daily goal based on your weight
- **Steps:** enter your steps manually and view a weekly chart, distance and calories burned
- **Profile:** see your body mass index, healthy weight range, and daily calorie and water needs

## Getting started

You need [Flutter](https://docs.flutter.dev/get-started/install) 3.35 or later.

```bash
git clone https://github.com/beyzanurcaglar/fittrack-flutter.git
cd fittrack-flutter
flutter pub get
flutter run
```

Run the tests:

```bash
flutter test
```

## Built with

- Flutter and Dart
- [Hive](https://pub.dev/packages/hive_flutter) for local storage
- [fl_chart](https://pub.dev/packages/fl_chart) for the weekly step chart

## Project structure

```
lib/
├── main.dart    Entry point
├── app.dart     Theme and first screen
├── data/        Local storage
├── models/      Profile and exercise calculations
├── screens/     Welcome, home, steps and profile
├── utils/       Date helpers
└── widgets/     Shared form, dialog and summary card
test/            Unit and widget tests
```

## How values are calculated

| Value | Method |
| --- | --- |
| Body mass index | weight / height² |
| Healthy weight range | body mass index between 18.5 and 24.9 |
| Daily calories | Harris-Benedict equation × activity multiplier |
| Daily water | weight (kg) × 0.033 L |
| Walking | 0.8 m and 0.04 kcal per step |

Results are estimates and are not medical advice.

## License

The source code is available under the [MIT License](LICENSE). The images in `assets/images` are not covered by this license.

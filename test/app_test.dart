import 'dart:typed_data';

import 'package:fittrack/app.dart';
import 'package:fittrack/data/storage.dart';
import 'package:fittrack/models/exercise.dart';
import 'package:fittrack/models/profile.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive_flutter/hive_flutter.dart';

const _profile = Profile(
  name: 'Alex',
  age: 22,
  heightCm: 165,
  weightKg: 60,
  gender: Gender.female,
  activity: ActivityLevel.medium,
);

void main() {
  late Storage storage;

  setUp(() async {
    // Passing bytes keeps the Hive box in memory instead of on disk.
    storage = Storage(
      profileBox: await Hive.openBox('profile', bytes: Uint8List(0)),
      dailyBox: await Hive.openBox('daily', bytes: Uint8List(0)),
      now: () => DateTime(2026, 12, 27, 12), // Sunday
    );
  });
  tearDown(Hive.close);

  Future<void> open(WidgetTester tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(FitTrackApp(storage: storage));
    await tester.pumpAndSettle();
  }

  Future<void> tap(WidgetTester tester, Finder finder) async {
    await tester.ensureVisible(finder);
    await tester.pumpAndSettle();
    await tester.tap(finder);
    await tester.pumpAndSettle();
  }

  testWidgets('rejects an empty form and opens home once completed', (
    tester,
  ) async {
    await open(tester);
    await tap(tester, find.text('Get started'));
    expect(find.text('Enter your name'), findsOneWidget);
    expect(find.text('Select a gender'), findsOneWidget);

    Future<void> fill(String label, String value) =>
        tester.enterText(find.widgetWithText(TextFormField, label), value);
    await fill('Name', 'Alex');
    await fill('Age', '22');
    await fill('Height (cm)', '165');
    await fill('Weight (kg)', '60,5');
    await tap(tester, find.byType(DropdownButtonFormField<Gender>));
    await tester.tap(find.text('Female').last);
    await tester.pumpAndSettle();
    await tap(tester, find.byType(DropdownButtonFormField<ActivityLevel>));
    await tester.tap(find.text('Moderately active').last);
    await tester.pumpAndSettle();
    await tap(tester, find.text('Get started'));

    expect(find.text('Hello, Alex'), findsOneWidget);
    expect(storage.profile!.weightKg, 60.5);
    expect(storage.profile!.activity, ActivityLevel.medium);
  });

  testWidgets('adds steps, water and exercise', (tester) async {
    await storage.saveProfile(_profile);
    await open(tester);

    await tap(tester, find.byTooltip('Add steps'));
    await tester.enterText(find.byType(TextField), '6500');
    await tap(tester, find.text('Save'));
    expect(find.text('6500'), findsOneWidget);

    await tap(tester, find.byTooltip('Add a glass of water (0.2 L)'));
    expect(find.text('0.2 / 2.0 L'), findsOneWidget);

    await tap(tester, find.textContaining('Tennis'));
    await tester.enterText(find.byType(TextField), '30');
    await tap(tester, find.text('Save'));
    expect(find.text('230 kcal'), findsOneWidget);
    expect(storage.minutesToday(Exercise.tennis), 30);
  });

  testWidgets('shows Sunday steps in the chart', (tester) async {
    await storage.saveProfile(_profile);
    await storage.addSteps(6500);
    await open(tester);
    await tap(tester, find.text('Steps'));

    final chart = tester.widget<BarChart>(find.byType(BarChart));
    expect(chart.data.barGroups.last.barRods.single.toY, 6500);
    expect(find.text('Sun'), findsOneWidget);
    expect(find.text('5.20 km'), findsOneWidget);
  });

  testWidgets('edits the profile and deletes data on sign-out', (tester) async {
    await storage.saveProfile(_profile);
    await open(tester);
    await tap(tester, find.text('Profile'));

    await tap(tester, find.text('Edit'));
    await tester.enterText(find.widgetWithText(TextFormField, 'Age'), '23');
    await tap(tester, find.text('Save changes'));
    expect(storage.profile!.age, 23);

    await tap(tester, find.text('Sign out'));
    await tap(tester, find.text('Delete and sign out'));
    expect(find.text("Welcome to FitTrack!"), findsOneWidget);
    expect(storage.profile, isNull);
  });
}

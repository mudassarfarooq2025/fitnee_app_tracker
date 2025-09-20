import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fitness_tracker/main.dart';

void main() {
  testWidgets('App launches and shows HomeScreen', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const FitnessApp());

    // Verify that the app bar title is shown.
    expect(find.text('Fitness Tracker'), findsOneWidget);

    // Verify that welcome text is shown on HomeScreen.
    expect(find.textContaining('Welcome'), findsOneWidget);

    // Verify that the FloatingActionButton is present.
    expect(find.byIcon(Icons.add), findsOneWidget);
  });
}

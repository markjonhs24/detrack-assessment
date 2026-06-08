// Widget tests for the location tracking app
//
// These tests verify the basic functionality of the location tracking
// feature including UI rendering and state management.

import 'package:flutter_test/flutter_test.dart';
import 'package:detrack_assesment/main.dart';

void main() {
  testWidgets('App loads without crashing', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const MyApp());

    // Verify that the location tracking screen is displayed
    expect(find.text('Location Tracker'), findsOneWidget);

    // Verify the start tracking button is present
    expect(find.text('Start Tracking'), findsOneWidget);
  });

  testWidgets('Initial state shows empty readings message',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    // Verify the empty state message is shown
    expect(find.text('No location readings yet'), findsOneWidget);
    expect(
      find.text('Press the button below to start tracking your location'),
      findsOneWidget,
    );
  });
}

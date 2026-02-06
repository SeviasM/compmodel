// Basic widget test for SmartHealth app

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:smart_health_app/main.dart';

void main() {
  testWidgets('SmartHealth app smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame
    await tester.pumpWidget(const SmartHealthApp());

    // Verify that the splash screen loads
    expect(find.text('SmartHealth'), findsOneWidget);
    expect(find.text('Your Health, Our Priority'), findsOneWidget);
  });
}

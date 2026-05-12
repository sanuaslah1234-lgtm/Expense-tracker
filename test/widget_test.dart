import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:money_tracker/main.dart';

void main() {
  group('CyberFit App UI Tests', () {
    testWidgets(
      'App launches and dashboard loads',
          (WidgetTester tester) async {
        // Load app
        await tester.pumpWidget(
          const CyberFitApp(),
        );

        // Wait for all animations
        await tester.pumpAndSettle();

        // Dashboard screen text
        expect(
          find.text('HELLO, COMMANDER'),
          findsOneWidget,
        );

        // Bottom nav icons
        expect(
          find.byIcon(Icons.fireplace),
          findsNothing,
        );
      },
    );

    testWidgets(
      'Navigate between screens',
          (WidgetTester tester) async {
        await tester.pumpWidget(
          const CyberFitApp(),
        );

        await tester.pumpAndSettle();

        // Dashboard visible
        expect(
          find.text('HELLO, COMMANDER'),
          findsOneWidget,
        );

        // Go to BMI screen
        await tester.tap(
          find.byIcon(Icons.calculate),
          warnIfMissed: false,
        );

        await tester.pumpAndSettle();

        // Go to Profile screen
        await tester.tap(
          find.byIcon(Icons.person),
          warnIfMissed: false,
        );

        await tester.pumpAndSettle();
      },
    );
  });
}
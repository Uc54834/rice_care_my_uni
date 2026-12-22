import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:rice_care/main.dart';

void main() {
  testWidgets('App navigation and farmer form validation work', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(360, 640);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const RiceCareApp());

    expect(find.text('RiceCare'), findsOneWidget);

    await tester.tap(find.text('Continue with Google'));
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.text('Continue'));
    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();
    expect(find.text('Please enter your name'), findsOneWidget);
    expect(find.text('Enter an age between 1 and 120'), findsOneWidget);
    expect(find.text('Please enter your address'), findsOneWidget);

    await tester.enterText(find.byType(TextFormField).at(0), 'Rice Farmer');
    await tester.enterText(find.byType(TextFormField).at(1), '35');
    await tester.enterText(find.byType(TextFormField).at(2), 'Colombo');
    tester.testTextInput.hide();
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('Continue'));
    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();
    expect(find.text('Identify Rice Disease'), findsOneWidget);

    await tester.ensureVisible(find.text('View Sample Result'));
    await tester.tap(find.text('View Sample Result'));
    await tester.pumpAndSettle();
    expect(find.text('Prediction Result'), findsOneWidget);

    await tester.ensureVisible(find.text('View Disease Information'));
    await tester.tap(find.text('View Disease Information'));
    await tester.pumpAndSettle();
    expect(find.text('Disease Information'), findsOneWidget);

    await tester.ensureVisible(find.text('Back to Results'));
    await tester.tap(find.text('Back to Results'));
    await tester.pumpAndSettle();
    expect(find.text('Prediction Result'), findsOneWidget);
  });
}

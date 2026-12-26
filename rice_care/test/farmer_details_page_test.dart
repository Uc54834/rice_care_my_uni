import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rice_care/screens/farmer_details_page.dart';
import 'package:rice_care/theme/app_theme.dart';

void main() {
  Future<void> pumpFarmerPage(
    WidgetTester tester, {
    required Size size,
    EdgeInsets viewInsets = EdgeInsets.zero,
  }) async {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.theme,
        home: MediaQuery(
          data: MediaQueryData(size: size, viewInsets: viewInsets),
          child: const FarmerDetailsPage(),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('renders cleanly on compact and standard Android sizes', (
    tester,
  ) async {
    await pumpFarmerPage(tester, size: const Size(360, 640));
    expect(tester.takeException(), isNull);
    expect(find.text('Farmer Registration'), findsOneWidget);
    expect(find.text('Personal Information'), findsOneWidget);
    expect(find.text('Step 1 of 2'), findsOneWidget);
    expect(find.text('50%'), findsOneWidget);

    await pumpFarmerPage(tester, size: const Size(412, 915));
    expect(tester.takeException(), isNull);
    expect(find.text('Continue'), findsOneWidget);

    // Keyboard open scenario
    await pumpFarmerPage(
      tester,
      size: const Size(360, 640),
      viewInsets: const EdgeInsets.only(bottom: 280),
    );
    expect(tester.takeException(), isNull);
  });

  testWidgets('switches UI text cleanly between English, Sinhala, and Tamil', (
    tester,
  ) async {
    await pumpFarmerPage(tester, size: const Size(412, 915));

    // English default: Sinhala and Tamil labels should not be shown together.
    expect(find.text('Farmer Registration'), findsOneWidget);
    expect(find.text('ගොවි ලියාපදිංචිය'), findsNothing);
    expect(find.text('விவசாயி பதிவு'), findsNothing);

    // Switch to Sinhala
    await tester.tap(find.text('සිං'));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    expect(find.text('ගොවි ලියාපදිංචිය'), findsOneWidget);
    expect(find.text('පෞද්ගලික තොරතුරු'), findsOneWidget);
    expect(find.text('ඉදිරියට'), findsOneWidget);
    expect(find.text('Farmer Registration'), findsNothing);

    // Switch to Tamil
    await tester.tap(find.text('த'));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    expect(find.text('விவசாயி பதிவு'), findsOneWidget);
    expect(find.text('தனிப்பட்ட தகவல்கள்'), findsOneWidget);
    expect(find.text('தொடர்க'), findsOneWidget);
    expect(find.text('ගොවි ලියාපදිංචිය'), findsNothing);

    // Back to English
    await tester.tap(find.text('EN'));
    await tester.pumpAndSettle();
    expect(find.text('Farmer Registration'), findsOneWidget);
    expect(find.text('Continue'), findsOneWidget);
  });

  testWidgets('validates empty fields and Sri Lankan old/new NIC formats', (
    tester,
  ) async {
    await pumpFarmerPage(tester, size: const Size(412, 915));

    await tester.ensureVisible(find.text('Continue'));
    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();

    expect(find.text('Please enter your NIC number'), findsOneWidget);
    expect(find.text('Please enter the farmer name'), findsOneWidget);
    expect(find.text('Enter an age between 1 and 120'), findsOneWidget);

    // Invalid NIC
    await tester.enterText(find.byType(TextFormField).at(0), '12345');
    await tester.pumpAndSettle();
    expect(find.text('Enter a valid Sri Lankan NIC number'), findsOneWidget);

    // Old NIC format
    await tester.enterText(find.byType(TextFormField).at(0), '123456789V');
    await tester.pumpAndSettle();
    expect(find.text('Enter a valid Sri Lankan NIC number'), findsNothing);

    // New NIC format
    await tester.enterText(find.byType(TextFormField).at(0), '200012345678');
    await tester.pumpAndSettle();
    expect(find.text('Enter a valid Sri Lankan NIC number'), findsNothing);

    // Valid name and age clear remaining errors
    await tester.enterText(find.byType(TextFormField).at(1), 'Kamal Perera');
    await tester.enterText(find.byType(TextFormField).at(2), '42');
    await tester.pumpAndSettle();
    expect(find.text('Please enter the farmer name'), findsNothing);
    expect(find.text('Enter an age between 1 and 120'), findsNothing);
  });
}

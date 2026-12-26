import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rice_care/screens/paddy_field_details_page.dart';
import 'package:rice_care/theme/app_theme.dart';

void main() {
  Future<void> pumpPaddyPage(
    WidgetTester tester, {
    required Size size,
    EdgeInsets viewInsets = EdgeInsets.zero,
    bool isAddingField = true,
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
          child: PaddyFieldDetailsPage(isAddingField: isAddingField),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  testWidgets(
    'renders cleanly across Android screen sizes and keyboard state',
    (tester) async {
      await pumpPaddyPage(tester, size: const Size(360, 640));
      expect(tester.takeException(), isNull);
      expect(find.text('Paddy Field Details'), findsOneWidget);
      expect(find.text('Add Paddy Field'), findsOneWidget);
      expect(find.text('Existing Farmer Profile'), findsNothing);
      expect(find.text('Submit'), findsOneWidget);
      expect(find.text('Save Field Details'), findsNothing);
      expect(find.text('Saved Paddy Fields'), findsOneWidget);

      await pumpPaddyPage(tester, size: const Size(412, 915));
      expect(tester.takeException(), isNull);
      expect(find.text('Cultivated Land Area'), findsOneWidget);
      expect(find.text('Rice Cultivation Information'), findsOneWidget);
      expect(find.text('Selected unit: Acres'), findsOneWidget);
      expect(find.text('3 months'), findsOneWidget);

      // Keyboard open scenario
      await pumpPaddyPage(
        tester,
        size: const Size(360, 640),
        viewInsets: const EdgeInsets.only(bottom: 280),
      );
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets('switches UI cleanly between English, Sinhala, and Tamil', (
    tester,
  ) async {
    await pumpPaddyPage(tester, size: const Size(412, 915));

    // English default
    expect(find.text('Add Paddy Field'), findsOneWidget);
    expect(find.text('කුඹුරු ඉඩම එක් කරන්න'), findsNothing);
    expect(find.text('நெல் வயலைச் சேர்க்கவும்'), findsNothing);

    // Switch to Sinhala
    await tester.tap(find.byKey(const ValueKey('lang_sinhala')));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    expect(find.text('කුඹුරු ඉඩම් විස්තර'), findsOneWidget);
    expect(find.text('කුඹුරු ඉඩම එක් කරන්න'), findsOneWidget);
    expect(find.text('වගා කරන භූමි ප්‍රමාණය'), findsOneWidget);
    expect(find.text('තෝරාගත් ඒකකය: අක්කර'), findsOneWidget);
    expect(find.text('ඉදිරිපත් කරන්න'), findsOneWidget);
    expect(find.text('සුරකින ලද කුඹුරු ඉඩම්'), findsOneWidget);
    expect(find.text('Add Paddy Field'), findsNothing);

    // Switch to Tamil
    await tester.tap(find.byKey(const ValueKey('lang_tamil')));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    expect(find.text('நெல் வயல் விவரங்கள்'), findsOneWidget);
    expect(find.text('நெல் வயலைச் சேர்க்கவும்'), findsOneWidget);
    expect(find.text('பயிரிடப்பட்ட நிலப் பரப்பளவு'), findsOneWidget);
    expect(find.text('தேர்ந்தெடுக்கப்பட்ட அலகு: ஏக்கர்'), findsOneWidget);
    expect(find.text('சமர்ப்பிக்கவும்'), findsOneWidget);
    expect(find.text('சேமிக்கப்பட்ட நெல் வயல்கள்'), findsOneWidget);
    expect(find.text('කුඹුරු ඉඩම එක් කරන්න'), findsNothing);

    // Back to English
    await tester.tap(find.byKey(const ValueKey('lang_english')));
    await tester.pumpAndSettle();
    expect(find.text('Add Paddy Field'), findsOneWidget);
    expect(find.text('Submit'), findsOneWidget);
  });

  testWidgets('validates area size, unit dropdown, rice variety, and age', (
    tester,
  ) async {
    await pumpPaddyPage(tester, size: const Size(412, 915));

    await tester.ensureVisible(find.text('Submit'));
    await tester.tap(find.text('Submit'));
    await tester.pumpAndSettle();

    expect(find.text('Enter a cultivated area greater than 0'), findsOneWidget);
    expect(find.text('Please enter the rice variety'), findsOneWidget);

    // Valid decimal area & variety clear validation errors
    await tester.enterText(find.byType(TextFormField).at(0), '2.5');
    await tester.enterText(find.byType(TextFormField).at(1), 'Samba');
    await tester.pumpAndSettle();

    expect(find.text('Enter a cultivated area greater than 0'), findsNothing);
    expect(find.text('Please enter the rice variety'), findsNothing);

    // Switch unit dropdown to Laas
    await tester.tap(find.byKey(const ValueKey('unit_english')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Laas').last);
    await tester.pumpAndSettle();
    expect(find.text('Selected unit: Laas'), findsOneWidget);

    // Switch rice age dropdown to 4 months
    await tester.ensureVisible(find.byKey(const ValueKey('age_english')));
    await tester.tap(find.byKey(const ValueKey('age_english')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('4 months').last);
    await tester.pumpAndSettle();
    expect(find.text('4 months'), findsOneWidget);
  });

  testWidgets(
    'loads all three assets and avoids overflow on compact 360x640 in all languages',
    (tester) async {
      await pumpPaddyPage(tester, size: const Size(360, 640));

      final assetPaths = tester
          .widgetList<Image>(find.byType(Image))
          .map((widget) => widget.image)
          .whereType<AssetImage>()
          .map((image) => image.assetName)
          .toSet();

      expect(
        assetPaths,
        containsAll(<String>[
          'assets/images/ricecare_logo.png',
          'assets/images/decorations/paddy_banner.png',
          'assets/images/decorations/bottom_wave.png',
        ]),
      );

      await tester.tap(find.byKey(const ValueKey('lang_sinhala')));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);

      await tester.tap(find.byKey(const ValueKey('lang_tamil')));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets('loads all three assets and avoids overflow on compact 360x640 in all languages', (
    tester,
  ) async {
    await pumpPaddyPage(tester, size: const Size(360, 640));

    final assetPaths = tester
        .widgetList<Image>(find.byType(Image))
        .map((widget) => widget.image)
        .whereType<AssetImage>()
        .map((image) => image.assetName)
        .toSet();

    expect(
      assetPaths,
      containsAll(<String>[
        'assets/images/ricecare_logo.png',
        'assets/images/decorations/paddy_banner.png',
        'assets/images/decorations/bottom_wave.png',
      ]),
    );

    await tester.tap(find.byKey(const ValueKey('lang_sinhala')));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);

    await tester.tap(find.byKey(const ValueKey('lang_tamil')));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
  });
}

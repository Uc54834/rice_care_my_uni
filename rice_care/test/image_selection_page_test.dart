import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rice_care/screens/image_selection_page.dart';
import 'package:rice_care/theme/app_theme.dart';

void main() {
  Future<void> pumpIdentificationPage(
    WidgetTester tester, {
    required Size size,
  }) async {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.theme,
        home: MediaQuery(
          data: MediaQueryData(size: size),
          child: const IdentificationPage(),
        ),
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 200));
  }

  testWidgets(
    'loads all required assets and renders cleanly on 360x640 and 412x915',
    (tester) async {
      await pumpIdentificationPage(tester, size: const Size(360, 640));
      expect(tester.takeException(), isNull);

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
          'assets/images/decorations/identification_paddy_banner.png',
          'assets/images/illustrations/rice_disease_scan.png',
          'assets/images/decorations/rice_upload_decoration.png',
          'assets/images/decorations/farmer_bottom_wave.png',
        ]),
      );

      expect(find.text('RiceCare'), findsOneWidget);
      expect(find.text('Rice Disease Detection'), findsOneWidget);
      expect(find.text('Identify Rice Disease'), findsOneWidget);
      expect(
        find.text('Capture or upload a rice plant image to identify diseases.'),
        findsOneWidget,
      );
      expect(find.text('Select Rice Plant Image'), findsOneWidget);
      expect(find.text('Capture Image'), findsOneWidget);
      expect(find.text('Choose from Gallery'), findsOneWidget);
      expect(find.text('View Prediction History'), findsOneWidget);
      expect(find.text('Add Another Paddy Field'), findsOneWidget);

      await pumpIdentificationPage(tester, size: const Size(412, 915));
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets('switches UI cleanly between English, Sinhala, and Tamil', (
    tester,
  ) async {
    await pumpIdentificationPage(tester, size: const Size(412, 915));

    // Switch to Sinhala
    await tester.tap(find.byKey(const ValueKey('lang_sinhala')));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 200));
    expect(tester.takeException(), isNull);
    expect(find.text('වී රෝග හඳුනා ගන්න'), findsOneWidget);
    expect(find.text('වී ශාක ඡායාරූපයක් තෝරන්න'), findsOneWidget);
    expect(find.text('ඡායාරූපයක් ගන්න'), findsOneWidget);
    expect(find.text('ගැලරියෙන් තෝරන්න'), findsOneWidget);
    expect(find.text('අනාවැකි ඉතිහාසය බලන්න'), findsOneWidget);
    expect(find.text('තවත් කුඹුරු ඉඩමක් එක් කරන්න'), findsOneWidget);

    // Switch to Tamil
    await tester.tap(find.byKey(const ValueKey('lang_tamil')));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 200));
    expect(tester.takeException(), isNull);
    expect(find.text('நெல் நோயைக் கண்டறியவும்'), findsOneWidget);
    expect(find.text('நெல் பயிர் படத்தைத் தேர்ந்தெடுக்கவும்'), findsOneWidget);
    expect(find.text('படம் எடுக்கவும்'), findsOneWidget);
    expect(find.text('கேலரியிலிருந்து தேர்வு'), findsOneWidget);
    expect(find.text('கணிப்பு வரலாற்றைப் பார்க்கவும்'), findsOneWidget);
    expect(find.text('மற்றொரு நெல் வயலைச் சேர்க்கவும்'), findsOneWidget);

    // Switch back to English
    await tester.tap(find.byKey(const ValueKey('lang_english')));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 200));
    expect(tester.takeException(), isNull);
    expect(find.text('Identify Rice Disease'), findsOneWidget);
  });
}

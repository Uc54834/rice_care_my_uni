import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rice_care/data/disease_data.dart';
import 'package:rice_care/screens/disease_information_page.dart';
import 'package:rice_care/widgets/app_language_selector.dart';

void main() {
  test('All disease classes provide expected chemical option counts', () {
    for (final lang in AppLanguage.values) {
      final deadHeart = DiseaseData.getInfo('Dead Heart', lang);
      final whiteHead = DiseaseData.getInfo('White Head', lang);
      final neckBlast = DiseaseData.getInfo('Neck Blast', lang);
      final healthy = DiseaseData.getInfo('Healthy Rice', lang);

      expect(deadHeart.chemicalOptions, hasLength(3));
      expect(deadHeart.hasChemicalControl, isTrue);
      expect(deadHeart.safetyWarning, isNotNull);

      expect(whiteHead.chemicalOptions, hasLength(3));
      expect(whiteHead.hasChemicalControl, isTrue);
      expect(whiteHead.safetyWarning, isNotNull);

      expect(neckBlast.chemicalOptions, hasLength(3));
      expect(neckBlast.hasChemicalControl, isTrue);
      expect(neckBlast.safetyWarning, isNotNull);

      expect(healthy.chemicalOptions, isEmpty);
      expect(healthy.hasChemicalControl, isFalse);
      expect(healthy.isHealthy, isTrue);
      expect(healthy.safetyWarning, isNull);
    }
  });

  testWidgets(
    'Neck Blast shows blast fungicides, no White Head text, and translates',
    (tester) async {
      tester.view.physicalSize = const Size(412, 915);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      await tester.pumpWidget(
        const MaterialApp(home: DiseaseInfoPage(disease: 'Neck Blast')),
      );
      await tester.pumpAndSettle();

      expect(find.text('Disease Information'), findsOneWidget);
      expect(find.text('Neck Blast'), findsWidgets);
      expect(find.textContaining('White Head'), findsNothing);
      expect(find.text('Chemical control — 3 options'), findsOneWidget);
      expect(find.text('Tricyclazole 75% WP'), findsOneWidget);
      expect(find.text('Isoprothiolane 400 g/l EC'), findsOneWidget);
      expect(find.text('Tebuconazole 250 g/l EC'), findsOneWidget);
      expect(find.text('Back to Results'), findsOneWidget);

      // Switch to Sinhala.
      await tester.tap(find.byKey(const ValueKey('lang_sinhala')));
      await tester.pumpAndSettle();
      expect(find.text('රෝග තොරතුරු'), findsOneWidget);
      expect(find.text('රසායනික පාලනය — විකල්ප 3ක්'), findsOneWidget);

      // Switch to Tamil.
      await tester.tap(find.byKey(const ValueKey('lang_tamil')));
      await tester.pumpAndSettle();
      expect(find.text('நோய் தகவல்கள்'), findsOneWidget);
      expect(
        find.text('இரசாயனக் கட்டுப்பாடு — 3 விருப்பங்கள்'),
        findsOneWidget,
      );

      expect(tester.takeException(), isNull);
    },
  );

  testWidgets(
    'Dead Heart and White Head show 3 stem borer chemicals and safety note',
    (tester) async {
      for (final disease in const ['Dead Heart', 'White Head']) {
        await tester.pumpWidget(
          MaterialApp(home: DiseaseInfoPage(disease: disease)),
        );
        await tester.pumpAndSettle();

        expect(find.text('Chemical control — 3 options'), findsOneWidget);
        expect(
          find.text('Chlorantraniliprole 20% + Thiamethoxam 20% WG'),
          findsOneWidget,
        );
        expect(find.text('Fipronil 0.3% GR'), findsOneWidget);
        expect(find.text('Thiocyclam 4% GR'), findsOneWidget);
        expect(find.textContaining('pre-harvest interval'), findsOneWidget);
        expect(tester.takeException(), isNull);
      }
    },
  );

  testWidgets('Healthy Rice hides chemical options on small screens', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(360, 640);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      const MaterialApp(home: DiseaseInfoPage(disease: 'Healthy Rice')),
    );
    await tester.pumpAndSettle();

    expect(find.text('Healthy Rice'), findsOneWidget);
    expect(find.text('Healthy crop care guidance'), findsOneWidget);
    expect(find.text('Chemical control — 3 options'), findsNothing);
    expect(find.text('Fipronil 0.3% GR'), findsNothing);
    expect(find.text('Tricyclazole 75% WP'), findsNothing);
    expect(tester.takeException(), isNull);
  });
}

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:image_picker/image_picker.dart';
import 'package:rice_care/screens/result_page.dart';
import 'package:rice_care/services/prediction_service.dart';

void main() {
  testWidgets(
    'displays prediction, probabilities, image, language toggle, and actions',
    (tester) async {
      tester.view.physicalSize = const Size(412, 846);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      await tester.pumpWidget(
        MaterialApp(
          home: ResultPage(
            image: XFile('selected.png'),
            prediction: PredictionResult(
              disease: 'Neck Blast',
              confidence: 73.5,
              probabilities: const [
                DiseaseProbability(disease: 'Dead Heart', probability: 0.1),
                DiseaseProbability(disease: 'Healthy Rice', probability: 0.1),
                DiseaseProbability(disease: 'Neck Blast', probability: 0.735),
                DiseaseProbability(disease: 'White Head', probability: 0.065),
              ],
            ),
          ),
        ),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 200));

      // Header, branding logo, result card, probabilities, and action buttons.
      expect(find.text('Prediction Result'), findsOneWidget);
      expect(find.text('Identification Completed'), findsOneWidget);
      expect(find.text('Neck Blast'), findsNWidgets(2));
      expect(find.text('Confidence: 73.5%'), findsOneWidget);
      expect(find.text('Class Probabilities'), findsOneWidget);
      expect(find.text('Dead Heart'), findsOneWidget);
      expect(find.text('Healthy Rice'), findsOneWidget);
      expect(find.text('White Head'), findsOneWidget);
      expect(find.text('View Disease Information'), findsOneWidget);
      expect(find.text('Prediction History'), findsOneWidget);
      expect(find.text('Identify Another Image'), findsOneWidget);
      expect(find.byType(Image), findsNWidgets(2));

      // Switch languages to Sinhala and Tamil.
      await tester.tap(find.byKey(const ValueKey('lang_sinhala')));
      await tester.pumpAndSettle();
      expect(find.text('අනාවැකි ප්‍රතිඵලය'), findsOneWidget);
      expect(find.text('රෝග සම්භාවිතාවන්'), findsOneWidget);

      await tester.tap(find.byKey(const ValueKey('lang_tamil')));
      await tester.pumpAndSettle();
      expect(find.text('கணிப்பு முடிவு'), findsOneWidget);
      expect(find.text('வகுப்பு நிகழ்தகவுகள்'), findsOneWidget);

      await tester.tap(find.byKey(const ValueKey('lang_english')));
      await tester.pumpAndSettle();

      // Verify View Disease Information button navigates properly.
      await tester.ensureVisible(find.text('View Disease Information'));
      await tester.tap(find.text('View Disease Information'));
      await tester.pumpAndSettle();
      expect(find.text('Disease Information'), findsOneWidget);
      expect(find.text('Neck Blast'), findsOneWidget);

      expect(tester.takeException(), isNull);
    },
  );
}

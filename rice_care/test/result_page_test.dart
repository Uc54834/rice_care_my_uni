import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:image_picker/image_picker.dart';
import 'package:rice_care/screens/result_page.dart';
import 'package:rice_care/services/prediction_service.dart';

void main() {
  testWidgets('displays the prediction, probabilities, and selected image', (
    tester,
  ) async {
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

    expect(find.text('Neck Blast'), findsNWidgets(2));
    expect(find.text('Confidence: 73.5%'), findsOneWidget);
    expect(find.text('Class probabilities'), findsOneWidget);
    expect(find.text('Dead Heart'), findsOneWidget);
    expect(find.text('Healthy Rice'), findsOneWidget);
    expect(find.text('White Head'), findsOneWidget);
    expect(find.byType(Image), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}

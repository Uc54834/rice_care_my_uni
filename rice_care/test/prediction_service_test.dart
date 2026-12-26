import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_litert/flutter_litert.dart';
import 'package:image/image.dart' as img;
import 'package:rice_care/services/prediction_service.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test(
    'preprocessing uses RGB, bilinear square resize, and verified scaling',
    () {
      final source = img.Image(width: 1, height: 1);
      source.setPixelRgb(0, 0, 255, 128, 0);
      final input = preprocessRiceImage(img.encodePng(source));

      expect(input.length, 224 * 224 * 3);
      expect(input[0], closeTo(1, 1e-6));
      expect(input[1], closeTo(128 / 127.5 - 1, 1e-6));
      expect(input[2], closeTo(-1, 1e-6));
      expect(input[(223 * 224 + 223) * 3], closeTo(1, 1e-6));
    },
  );

  test('loads the bundled model and predicts a decoded image', () async {
    final service = PredictionService();
    final tempDirectory = await Directory.systemTemp.createTemp(
      'ricecare_prediction_test_',
    );
    addTearDown(service.dispose);
    addTearDown(() => tempDirectory.delete(recursive: true));

    await service.initialize();
    expect(service.inputTensors.single.shape, [1, 224, 224, 3]);
    expect(service.inputTensors.single.type, TensorType.float32);
    expect(service.inputTensors.single.quantizationScale, 0);
    expect(service.inputTensors.single.quantizationZeroPoint, 0);
    expect(service.outputTensors.single.shape, [1, 4]);
    expect(service.outputTensors.single.type, TensorType.float32);
    expect(service.outputTensors.single.quantizationScale, 0);
    expect(service.outputTensors.single.quantizationZeroPoint, 0);

    final image = img.Image(width: 32, height: 24);
    img.fill(image, color: img.ColorRgb8(80, 150, 35));
    final file = File('${tempDirectory.path}\\rice_leaf.png');
    await file.writeAsBytes(img.encodePng(image));

    final result = await service.predict(file);
    expect(riceDiseaseLabels, contains(result.disease));
    expect(result.confidence, inInclusiveRange(0, 100));
    expect(
      result.probabilities.map((item) => item.disease).toList(),
      riceDiseaseLabels,
    );
    expect(
      result.probabilities.fold<double>(
        0,
        (total, item) => total + item.probability,
      ),
      closeTo(1, 1e-3),
    );
  });
}

import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_litert/flutter_litert.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('inspects the bundled rice disease model tensors', () async {
    final interpreter = await Interpreter.fromAsset(
      'assets/models/rice_disease_model_fixed.tflite',
    );
    addTearDown(interpreter.close);

    for (final tensor in interpreter.getInputTensors()) {
      // ignore: avoid_print
      print(
        'MODEL INPUT ${tensor.name}: ${tensor.shape} ${tensor.type} '
        'quantization=${tensor.params}',
      );
      expect(tensor.shape, [1, 224, 224, 3]);
      expect(tensor.type, TensorType.float32);
      expect(tensor.params.scale, 0);
      expect(tensor.params.zeroPoint, 0);
    }
    for (final tensor in interpreter.getOutputTensors()) {
      // ignore: avoid_print
      print(
        'MODEL OUTPUT ${tensor.name}: ${tensor.shape} ${tensor.type} '
        'quantization=${tensor.params}',
      );
      expect(tensor.shape, [1, 4]);
      expect(tensor.type, TensorType.float32);
      expect(tensor.params.scale, 0);
      expect(tensor.params.zeroPoint, 0);
    }

    final input = [
      List.generate(
        224,
        (_) => List.generate(224, (_) => List<double>.filled(3, 0)),
      ),
    ];
    final output = [List<double>.filled(4, 0)];
    interpreter.run(input, output);

    expect(output.single, everyElement(inInclusiveRange(0.0, 1.0)));
    expect(output.single.reduce((sum, value) => sum + value), closeTo(1, 1e-5));
  });
}

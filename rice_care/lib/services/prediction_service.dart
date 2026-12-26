import 'dart:async';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter_litert/flutter_litert.dart';
import 'package:image/image.dart' as img;

const _modelAssetPath = 'assets/models/rice_disease_model_fixed.tflite';
const _inputWidth = 224;
const _inputHeight = 224;
const _inputChannels = 3;

// The class order is the model order provided for this trained artifact.
const riceDiseaseLabels = <String>[
  'Dead Heart',
  'Healthy Rice',
  'Neck Blast',
  'White Head',
];

class PredictionTensorInfo {
  final String name;
  final List<int> shape;
  final TensorType type;
  final double quantizationScale;
  final int quantizationZeroPoint;

  const PredictionTensorInfo({
    required this.name,
    required this.shape,
    required this.type,
    required this.quantizationScale,
    required this.quantizationZeroPoint,
  });

  factory PredictionTensorInfo.fromTensor(Tensor tensor) {
    final params = tensor.params;
    return PredictionTensorInfo(
      name: tensor.name,
      shape: List.unmodifiable(tensor.shape),
      type: tensor.type,
      quantizationScale: params.scale,
      quantizationZeroPoint: params.zeroPoint,
    );
  }
}

class DiseaseProbability {
  final String disease;
  final double probability;

  const DiseaseProbability({required this.disease, required this.probability});
}

class PredictionResult {
  final String disease;
  final double confidence;
  final List<DiseaseProbability> probabilities;

  PredictionResult({
    required this.disease,
    required this.confidence,
    required List<DiseaseProbability> probabilities,
  }) : probabilities = List.unmodifiable(probabilities);
}

class PredictionException implements Exception {
  final String message;
  final Object? cause;

  const PredictionException(this.message, [this.cause]);

  @override
  String toString() => cause == null ? message : '$message ($cause)';
}

class PredictionService {
  Interpreter? _interpreter;
  IsolateInterpreter? _isolateInterpreter;
  Future<void>? _initializing;
  bool _disposed = false;
  bool _predictionInProgress = false;
  List<PredictionTensorInfo> _inputTensors = const [];
  List<PredictionTensorInfo> _outputTensors = const [];

  List<PredictionTensorInfo> get inputTensors =>
      List.unmodifiable(_inputTensors);

  List<PredictionTensorInfo> get outputTensors =>
      List.unmodifiable(_outputTensors);

  Future<void> initialize() async {
    if (_disposed) {
      throw StateError('PredictionService has been disposed.');
    }
    if (_interpreter != null) return;

    final initialization = _initializing ??= _initializeInterpreter();
    try {
      await initialization;
    } catch (_) {
      if (identical(_initializing, initialization)) {
        _initializing = null;
      }
      rethrow;
    }
  }

  Future<void> _initializeInterpreter() async {
    Interpreter? interpreter;
    IsolateInterpreter? isolate;
    try {
      interpreter = await Interpreter.fromAsset(_modelAssetPath);
      final inputTensors = interpreter.getInputTensors();
      final outputTensors = interpreter.getOutputTensors();
      _validateModelContract(inputTensors, outputTensors);

      isolate = await IsolateInterpreter.create(
        address: interpreter.address,
        debugName: 'RiceCarePrediction',
      );
      if (_disposed) {
        throw StateError('PredictionService was disposed while initializing.');
      }

      _inputTensors = inputTensors
          .map(PredictionTensorInfo.fromTensor)
          .toList(growable: false);
      _outputTensors = outputTensors
          .map(PredictionTensorInfo.fromTensor)
          .toList(growable: false);
      _interpreter = interpreter;
      _isolateInterpreter = isolate;
    } catch (error) {
      if (isolate != null) {
        await isolate.close();
      }
      interpreter?.close();
      if (error is PredictionException) rethrow;
      throw PredictionException(
        'Unable to initialize the rice disease model.',
        error,
      );
    }
  }

  void _validateModelContract(List<Tensor> inputs, List<Tensor> outputs) {
    if (inputs.length != 1 ||
        inputs.single.shape.join(',') != '1,224,224,3' ||
        inputs.single.type != TensorType.float32) {
      throw PredictionException(
        'Unsupported model input. Expected one unquantized float32 tensor '
        'with shape [1, 224, 224, 3].',
      );
    }
    if (outputs.length != 1 ||
        outputs.single.shape.join(',') != '1,4' ||
        outputs.single.type != TensorType.float32) {
      throw PredictionException(
        'Unsupported model output. Expected one unquantized float32 tensor '
        'with shape [1, 4].',
      );
    }
  }

  Future<PredictionResult> predict(File imageFile) async {
    if (_disposed) {
      throw StateError('PredictionService has been disposed.');
    }
    if (_predictionInProgress) {
      throw StateError('A prediction is already in progress.');
    }

    _predictionInProgress = true;
    try {
      await initialize();
      if (!await imageFile.exists()) {
        throw const PredictionException('The selected image no longer exists.');
      }

      final bytes = await imageFile.readAsBytes();
      if (bytes.isEmpty) {
        throw const PredictionException('The selected image is empty.');
      }

      final input = await compute(
        preprocessRiceImage,
        bytes,
        debugLabel: 'rice_image_preprocessing',
      );
      final output = Float32List(riceDiseaseLabels.length);
      final isolate = _isolateInterpreter;
      if (isolate == null) {
        throw StateError('The model interpreter is not available.');
      }
      await isolate.run(input, output);

      final probabilities = output.toList(growable: false);
      if (probabilities.any(
        (value) => !value.isFinite || value < 0 || value > 1,
      )) {
        throw const PredictionException(
          'The model returned invalid class probabilities.',
        );
      }
      final sum = probabilities.fold<double>(
        0,
        (total, value) => total + value,
      );
      if ((sum - 1).abs() > 0.001) {
        throw const PredictionException(
          'The model output did not contain normalized probabilities.',
        );
      }

      var bestIndex = 0;
      for (var index = 1; index < probabilities.length; index++) {
        if (probabilities[index] > probabilities[bestIndex]) {
          bestIndex = index;
        }
      }

      return PredictionResult(
        disease: riceDiseaseLabels[bestIndex],
        confidence: probabilities[bestIndex] * 100,
        probabilities: [
          for (var index = 0; index < probabilities.length; index++)
            DiseaseProbability(
              disease: riceDiseaseLabels[index],
              probability: probabilities[index],
            ),
        ],
      );
    } on PredictionException {
      rethrow;
    } catch (error) {
      throw PredictionException('Unable to predict this image.', error);
    } finally {
      _predictionInProgress = false;
    }
  }

  void dispose() {
    if (_disposed) return;
    _disposed = true;
    final isolate = _isolateInterpreter;
    _isolateInterpreter = null;
    if (isolate != null) {
      unawaited(isolate.close());
    }
    _interpreter?.close();
    _interpreter = null;
  }
}

Float32List preprocessRiceImage(Uint8List imageBytes) {
  final decoded = img.decodeImage(imageBytes);
  if (decoded == null) {
    throw const PredictionException(
      'The selected file is not a supported image.',
    );
  }

  final resized = img.copyResize(
    decoded,
    width: _inputWidth,
    height: _inputHeight,
    maintainAspect: false,
    interpolation: img.Interpolation.linear,
  );
  final input = Float32List(_inputWidth * _inputHeight * _inputChannels);
  var offset = 0;
  for (var y = 0; y < _inputHeight; y++) {
    for (var x = 0; x < _inputWidth; x++) {
      final pixel = resized.getPixel(x, y);
      input[offset++] = pixel.r.toDouble() / 127.5 - 1;
      input[offset++] = pixel.g.toDouble() / 127.5 - 1;
      input[offset++] = pixel.b.toDouble() / 127.5 - 1;
    }
  }
  return input;
}

import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';

import 'result_page.dart';
import 'paddy_field_details_page.dart';
import 'prediction_history_page.dart';
import '../services/prediction_service.dart';

class IdentificationPage extends StatefulWidget {
  const IdentificationPage({super.key});

  @override
  State<IdentificationPage> createState() => _IdentificationPageState();
}

class _IdentificationPageState extends State<IdentificationPage> {
  final ImagePicker _imagePicker = ImagePicker();
  final PredictionService _predictionService = PredictionService();
  XFile? _selectedImage;
  bool _isPickingImage = false;
  bool _isInitializingModel = true;
  bool _isPredicting = false;
  String? _modelError;

  @override
  void initState() {
    super.initState();
    _initializeModel();
  }

  @override
  void dispose() {
    _predictionService.dispose();
    super.dispose();
  }

  Future<void> _initializeModel() async {
    setState(() {
      _isInitializingModel = true;
      _modelError = null;
    });
    try {
      await _predictionService.initialize();
    } catch (error) {
      if (mounted) {
        setState(() => _modelError = error.toString());
      }
    } finally {
      if (mounted) {
        setState(() => _isInitializingModel = false);
      }
    }
  }

  Future<void> _pickImage(ImageSource source) async {
    if (_isPickingImage) return;

    setState(() => _isPickingImage = true);
    try {
      final image = await _imagePicker.pickImage(source: source);
      if (image == null || !mounted) return;

      if (!await _isSupportedImage(image)) {
        _showMessage(
          'This file is not a supported or readable image. Please choose another image.',
        );
        return;
      }

      setState(() => _selectedImage = image);
    } on PlatformException catch (error) {
      _showPickerError(source, error);
    } on FileSystemException {
      _showMessage(
        'The selected image could not be read. Please choose another image.',
      );
    } finally {
      if (mounted) {
        setState(() => _isPickingImage = false);
      }
    }
  }

  Future<bool> _isSupportedImage(XFile image) async {
    final bytes = await image.readAsBytes();
    if (bytes.isEmpty) return false;

    ui.Codec? codec;
    try {
      codec = await ui.instantiateImageCodec(bytes, targetWidth: 64);
      final frame = await codec.getNextFrame();
      frame.image.dispose();
      return true;
    } on Exception {
      return false;
    } finally {
      codec?.dispose();
    }
  }

  void _showPickerError(ImageSource source, PlatformException error) {
    final action = source == ImageSource.camera ? 'camera' : 'photo library';
    final code = error.code.toLowerCase();
    final message = code.contains('access_denied')
        ? 'Permission to use the $action was denied. Enable it in your device settings and try again.'
        : 'Unable to open the $action. Please try again.';
    _showMessage(message);
  }

  void _showMessage(String message) {
    if (!mounted) return;
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
  }

  void _removeSelectedImage() {
    setState(() => _selectedImage = null);
  }

  Future<void> _predictSelectedImage() async {
    final image = _selectedImage;
    if (image == null) {
      _showMessage('Select or capture a rice plant image first.');
      return;
    }
    if (_isPredicting || _isInitializingModel || _modelError != null) return;

    setState(() => _isPredicting = true);
    try {
      final prediction = await _predictionService.predict(File(image.path));
      if (!mounted) return;
      await Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => ResultPage(prediction: prediction, image: image),
        ),
      );
    } catch (error) {
      _showMessage('Prediction failed: $error');
    } finally {
      if (mounted) setState(() => _isPredicting = false);
    }
  }

  void _openHistory() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const PredictionHistoryPage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Rice Disease Detection'),
        actions: [
          IconButton(
            tooltip: 'Prediction history',
            onPressed: _openHistory,
            icon: const Icon(Icons.history),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(22),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 25),

            const Icon(Icons.eco, size: 75, color: Color(0xFF218838)),

            const SizedBox(height: 15),

            const Text(
              'Identify Rice Disease',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 10),

            const Text(
              'Capture or upload a rice plant image to identify diseases.',
              textAlign: TextAlign.center,
            ),

            const SizedBox(height: 35),

            Container(
              height: 210,
              width: double.infinity,
              decoration: BoxDecoration(
                color: const Color(0xFFEAF5EC),
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: const Color(0xFFB7DDBD)),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(17),
                child: _selectedImage == null
                    ? const Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.add_photo_alternate_outlined,
                            size: 65,
                            color: Color(0xFF218838),
                          ),
                          SizedBox(height: 12),
                          Text('Select Rice Plant Image'),
                        ],
                      )
                    : Stack(
                        fit: StackFit.expand,
                        children: [
                          Image.file(
                            File(_selectedImage!.path),
                            fit: BoxFit.cover,
                            cacheWidth: 1000,
                            errorBuilder: (context, error, stackTrace) =>
                                const Center(
                                  child: Text('Unable to preview this image'),
                                ),
                          ),
                          Positioned(
                            top: 8,
                            right: 8,
                            child: Material(
                              color: Colors.white.withValues(alpha: 0.92),
                              shape: const CircleBorder(),
                              child: IconButton(
                                tooltip: 'Remove selected image',
                                onPressed: _isPredicting
                                    ? null
                                    : _removeSelectedImage,
                                icon: const Icon(
                                  Icons.close,
                                  color: Color(0xFF218838),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
              ),
            ),

            const SizedBox(height: 25),

            SizedBox(
              width: double.infinity,
              height: 52,
              child: OutlinedButton.icon(
                icon: const Icon(Icons.camera_alt),
                label: const Text('Capture Image'),
                onPressed: _isPickingImage || _isPredicting
                    ? null
                    : () => _pickImage(ImageSource.camera),
              ),
            ),

            const SizedBox(height: 12),

            SizedBox(
              width: double.infinity,
              height: 52,
              child: OutlinedButton.icon(
                icon: const Icon(Icons.photo_library),
                label: const Text('Choose from Gallery'),
                onPressed: _isPickingImage || _isPredicting
                    ? null
                    : () => _pickImage(ImageSource.gallery),
              ),
            ),

            SizedBox(
              width: double.infinity,
              height: 52,
              child: _modelError == null
                  ? ElevatedButton.icon(
                      icon: _isPredicting || _isInitializingModel
                          ? const SizedBox(
                              width: 20,
                              height: 20,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: Colors.white,
                              ),
                            )
                          : const Icon(Icons.search),
                      label: Text(
                        _isPredicting
                            ? 'Predicting...'
                            : _isInitializingModel
                            ? 'Loading model...'
                            : 'Predict Disease',
                      ),
                      onPressed:
                          _selectedImage == null ||
                              _isPredicting ||
                              _isInitializingModel
                          ? null
                          : _predictSelectedImage,
                    )
                  : OutlinedButton.icon(
                      icon: const Icon(Icons.refresh),
                      label: const Text('Retry Model Initialization'),
                      onPressed: _isPredicting ? null : _initializeModel,
                    ),
            ),
            if (_modelError != null) ...[
              const SizedBox(height: 8),
              Text(
                'Model initialization failed: $_modelError',
                style: const TextStyle(color: Colors.red),
                textAlign: TextAlign.center,
              ),
            ],
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              height: 52,
              child: OutlinedButton.icon(
                icon: const Icon(Icons.add),
                label: const Text('Add Another Paddy Field'),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) =>
                          const PaddyFieldDetailsPage(isAddingField: true),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

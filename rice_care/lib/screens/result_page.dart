import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import '../services/prediction_history_service.dart';
import '../services/prediction_service.dart';
import '../theme/app_theme.dart';
import 'disease_information_page.dart';
import 'prediction_history_page.dart';

class ResultPage extends StatefulWidget {
  final PredictionResult prediction;
  final XFile image;

  const ResultPage({super.key, required this.prediction, required this.image});

  @override
  State<ResultPage> createState() => _ResultPageState();
}

class _ResultPageState extends State<ResultPage> {
  final PredictionHistoryService _historyService = PredictionHistoryService();

  String? _imagePath;
  String? _saveError;
  bool _isUploading = false;
  bool _imageUploaded = false;
  bool _isSaved = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _savePrediction();
    });
  }

  Future<void> _savePrediction() async {
    if (_isUploading || _isSaved) return;
    setState(() {
      _isUploading = true;
      _saveError = null;
    });

    try {
      var imagePath = _imagePath;
      if (imagePath == null) {
        imagePath = _historyService.createImagePath();
        _imagePath = imagePath;
      }

      if (!_imageUploaded) {
        await _historyService.uploadOriginalImage(
          image: widget.image,
          imagePath: imagePath,
        );
        _imageUploaded = true;
        if (mounted) setState(() {});
      }

      await _historyService.insertPrediction(
        imagePath: imagePath,
        prediction: widget.prediction,
      );
      if (mounted) setState(() => _isSaved = true);
    } catch (error) {
      if (mounted) setState(() => _saveError = error.toString());
    } finally {
      if (mounted) setState(() => _isUploading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final prediction = widget.prediction;
    return Scaffold(
      appBar: AppBar(title: const Text('Prediction Result')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(22),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(18),
              child: Image.file(
                File(widget.image.path),
                height: 210,
                width: double.infinity,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => Container(
                  height: 210,
                  width: double.infinity,
                  color: AppTheme.lightGreen,
                  child: const Icon(
                    Icons.image_not_supported_outlined,
                    size: 72,
                    color: AppTheme.primaryGreen,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 25),
            const Text(
              'Identification Completed',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            Container(
              padding: const EdgeInsets.all(18),
              width: double.infinity,
              decoration: BoxDecoration(
                color: AppTheme.lightGreen,
                borderRadius: BorderRadius.circular(15),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Predicted Disease'),
                  const SizedBox(height: 10),
                  Text(
                    prediction.disease,
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: AppTheme.darkGreen,
                    ),
                  ),
                  const SizedBox(height: 15),
                  Text(
                    'Confidence: ${prediction.confidence.toStringAsFixed(1)}%',
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            _SaveStatus(
              isUploading: _isUploading,
              imageUploaded: _imageUploaded,
              isSaved: _isSaved,
              error: _saveError,
              onRetry: _savePrediction,
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(15),
                border: Border.all(color: AppTheme.borderGreen),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Class probabilities',
                    style: TextStyle(
                      color: AppTheme.darkGreen,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 12),
                  for (final item in prediction.probabilities) ...[
                    Row(
                      children: [
                        Expanded(child: Text(item.disease)),
                        Text('${(item.probability * 100).toStringAsFixed(1)}%'),
                      ],
                    ),
                    const SizedBox(height: 5),
                    LinearProgressIndicator(
                      value: item.probability.clamp(0.0, 1.0),
                      color: AppTheme.primaryGreen,
                      backgroundColor: AppTheme.lightGreen,
                      borderRadius: BorderRadius.circular(4),
                    ),
                    const SizedBox(height: 12),
                  ],
                ],
              ),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) =>
                          DiseaseInfoPage(disease: prediction.disease),
                    ),
                  );
                },
                child: const Text('View Disease Information'),
              ),
            ),
            const SizedBox(height: 10),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                icon: const Icon(Icons.history),
                label: const Text('Prediction History'),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const PredictionHistoryPage(),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 10),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                icon: const Icon(Icons.arrow_back),
                label: const Text('Identify Another Image'),
                onPressed: () => Navigator.pop(context),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SaveStatus extends StatelessWidget {
  final bool isUploading;
  final bool imageUploaded;
  final bool isSaved;
  final String? error;
  final VoidCallback onRetry;

  const _SaveStatus({
    required this.isUploading,
    required this.imageUploaded,
    required this.isSaved,
    required this.error,
    required this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    if (isUploading) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            imageUploaded
                ? 'Saving prediction to your history...'
                : 'Uploading original image securely...',
          ),
          const SizedBox(height: 8),
          const LinearProgressIndicator(color: AppTheme.primaryGreen),
        ],
      );
    }
    if (isSaved) {
      return const Row(
        children: [
          Icon(Icons.cloud_done, color: AppTheme.primaryGreen),
          SizedBox(width: 8),
          Expanded(child: Text('Image uploaded and prediction saved.')),
        ],
      );
    }

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF3E0),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          const Icon(Icons.cloud_off, color: Colors.deepOrange),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              error == null
                  ? 'Prediction is ready to save.'
                  : 'Prediction is preserved, but saving failed: $error',
            ),
          ),
          const SizedBox(width: 8),
          TextButton(
            onPressed: onRetry,
            child: Text(imageUploaded ? 'Retry save' : 'Retry upload'),
          ),
        ],
      ),
    );
  }
}

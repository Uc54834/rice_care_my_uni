import 'dart:math';
import 'dart:typed_data';

import 'package:image_picker/image_picker.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'prediction_service.dart';

const _imageBucket = 'rice-disease-images';

class PredictionHistoryEntry {
  final String id;
  final String userId;
  final String imagePath;
  final String disease;
  final double confidence;
  final DateTime createdAt;

  const PredictionHistoryEntry({
    required this.id,
    required this.userId,
    required this.imagePath,
    required this.disease,
    required this.confidence,
    required this.createdAt,
  });

  factory PredictionHistoryEntry.fromJson(Map<String, dynamic> json) {
    final confidence = json['confidence'];
    final createdAt = DateTime.tryParse(json['created_at'] as String? ?? '');
    if (confidence is! num || createdAt == null) {
      throw const FormatException(
        'Prediction history record has invalid confidence or timestamp.',
      );
    }

    return PredictionHistoryEntry(
      id: json['id'] as String,
      userId: json['user_id'] as String,
      imagePath: json['image_path'] as String,
      disease: json['predicted_disease'] as String,
      confidence: confidence.toDouble(),
      createdAt: createdAt,
    );
  }
}

class PredictionHistoryService {
  final SupabaseClient? _supabaseOverride;

  PredictionHistoryService({SupabaseClient? supabase})
    : _supabaseOverride = supabase;

  SupabaseClient get _supabase => _supabaseOverride ?? Supabase.instance.client;

  String createImagePath() {
    final userId = _authenticatedUserId;
    final timestamp = DateTime.now().toUtc().microsecondsSinceEpoch;
    final randomSuffix = Random.secure()
        .nextInt(0x7fffffff)
        .toRadixString(16)
        .padLeft(8, '0');
    return '$userId/${timestamp}_$randomSuffix.jpg';
  }

  Future<void> uploadOriginalImage({
    required XFile image,
    required String imagePath,
  }) async {
    final userId = _authenticatedUserId;
    _validateOwnedImagePath(imagePath, userId);

    final bytes = await image.readAsBytes();
    if (bytes.isEmpty) {
      throw const FormatException('The selected image is empty.');
    }

    await _supabase.storage
        .from(_imageBucket)
        .uploadBinary(
          imagePath,
          bytes,
          fileOptions: FileOptions(
            contentType: _contentTypeFor(bytes),
            upsert: true,
          ),
        );
  }

  Future<void> insertPrediction({
    required String imagePath,
    required PredictionResult prediction,
  }) async {
    final userId = _authenticatedUserId;
    _validateOwnedImagePath(imagePath, userId);

    final values = {
      'user_id': userId,
      'image_path': imagePath,
      'predicted_disease': prediction.disease,
      'confidence': prediction.confidence,
    };

    try {
      await _supabase.from('prediction_history').insert(values);
    } on PostgrestException catch (error) {
      if (error.code != '23505') rethrow;

      final existing = await _supabase
          .from('prediction_history')
          .select('id')
          .eq('user_id', userId)
          .eq('image_path', imagePath)
          .maybeSingle();
      if (existing == null) rethrow;
    }
  }

  Future<List<PredictionHistoryEntry>> fetchPredictions({
    required int offset,
    int limit = 25,
  }) async {
    final userId = _authenticatedUserId;
    final rows = await _supabase
        .from('prediction_history')
        .select(
          'id, user_id, image_path, predicted_disease, confidence, created_at',
        )
        .eq('user_id', userId)
        .order('created_at', ascending: false)
        .range(offset, offset + limit - 1);

    return rows
        .map(
          (row) =>
              PredictionHistoryEntry.fromJson(Map<String, dynamic>.from(row)),
        )
        .toList(growable: false);
  }

  Future<int> fetchPredictionCount() async {
    final userId = _authenticatedUserId;
    return _supabase
        .from('prediction_history')
        .count(CountOption.exact)
        .eq('user_id', userId);
  }

  Future<void> deletePrediction(String id) async {
    final userId = _authenticatedUserId;
    final deleted = await _supabase
        .from('prediction_history')
        .delete()
        .eq('id', id)
        .eq('user_id', userId)
        .select('id')
        .maybeSingle();

    if (deleted == null) {
      throw StateError(
        'Prediction record was not found or could not be deleted.',
      );
    }
  }

  Future<String> createImageSignedUrl(String imagePath) async {
    _validateOwnedImagePath(imagePath, _authenticatedUserId);
    return _supabase.storage
        .from(_imageBucket)
        .createSignedUrl(imagePath, 3600);
  }

  String get _authenticatedUserId {
    final userId = _supabase.auth.currentUser?.id;
    if (userId == null || userId.isEmpty) {
      throw StateError('Sign in before accessing prediction history.');
    }
    return userId;
  }

  void _validateOwnedImagePath(String imagePath, String userId) {
    final parts = imagePath.split('/');
    if (parts.length != 2 ||
        parts.first != userId ||
        !parts.last.endsWith('.jpg')) {
      throw ArgumentError.value(
        imagePath,
        'imagePath',
        'Image path must belong to the authenticated user.',
      );
    }
  }

  String _contentTypeFor(Uint8List bytes) {
    if (bytes.length >= 3 &&
        bytes[0] == 0xff &&
        bytes[1] == 0xd8 &&
        bytes[2] == 0xff) {
      return 'image/jpeg';
    }
    if (bytes.length >= 8 &&
        bytes[0] == 0x89 &&
        bytes[1] == 0x50 &&
        bytes[2] == 0x4e &&
        bytes[3] == 0x47) {
      return 'image/png';
    }
    if (bytes.length >= 12 &&
        bytes[0] == 0x52 &&
        bytes[1] == 0x49 &&
        bytes[2] == 0x46 &&
        bytes[3] == 0x46 &&
        bytes[8] == 0x57 &&
        bytes[9] == 0x45 &&
        bytes[10] == 0x42 &&
        bytes[11] == 0x50) {
      return 'image/webp';
    }
    if (bytes.length >= 6 &&
        (String.fromCharCodes(bytes.sublist(0, 6)) == 'GIF87a' ||
            String.fromCharCodes(bytes.sublist(0, 6)) == 'GIF89a')) {
      return 'image/gif';
    }
    if (bytes.length >= 2 && bytes[0] == 0x42 && bytes[1] == 0x4d) {
      return 'image/bmp';
    }
    return 'application/octet-stream';
  }
}

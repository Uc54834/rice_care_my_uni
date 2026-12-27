import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rice_care/screens/prediction_history_page.dart';
import 'package:rice_care/services/prediction_history_service.dart';
import 'package:rice_care/widgets/app_language_selector.dart';

class _FakePredictionHistoryService extends PredictionHistoryService {
  final List<PredictionHistoryEntry> records;
  final List<String> deletedIds = [];
  bool failDelete = false;
  bool failSignedUrl = true;

  _FakePredictionHistoryService(this.records);

  @override
  Future<List<PredictionHistoryEntry>> fetchPredictions({
    required int offset,
    int limit = 25,
  }) async {
    if (offset >= records.length) return const [];
    return records.skip(offset).take(limit).toList(growable: false);
  }

  @override
  Future<int> fetchPredictionCount() async => records.length;

  @override
  Future<void> deletePrediction(String id) async {
    if (failDelete) {
      throw StateError('Simulated delete error');
    }
    deletedIds.add(id);
    records.removeWhere((item) => item.id == id);
  }

  @override
  Future<String> createImageSignedUrl(String imagePath) async {
    if (failSignedUrl) {
      throw StateError('No image available in unit test');
    }
    return 'https://example.invalid/$imagePath';
  }
}

List<PredictionHistoryEntry> _sampleEntries() => [
  PredictionHistoryEntry(
    id: '1',
    userId: 'user-1',
    imagePath: 'user-1/1.jpg',
    disease: 'Dead Heart',
    confidence: 98.2,
    createdAt: DateTime(2026, 12, 27, 0, 51),
  ),
  PredictionHistoryEntry(
    id: '2',
    userId: 'user-1',
    imagePath: 'user-1/2.jpg',
    disease: 'White Head',
    confidence: 86.1,
    createdAt: DateTime(2026, 12, 26, 23, 6),
  ),
  PredictionHistoryEntry(
    id: '3',
    userId: 'user-1',
    imagePath: 'user-1/3.jpg',
    disease: 'Healthy Rice',
    confidence: 97.4,
    createdAt: DateTime(2026, 12, 26, 21, 36),
  ),
];

void main() {
  testWidgets(
    'Renders header, 3 history cards, switches languages, and deletes record',
    (WidgetTester tester) async {
      tester.view.physicalSize = const Size(412, 846);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      final fakeService = _FakePredictionHistoryService(_sampleEntries());

      await tester.pumpWidget(
        MaterialApp(home: PredictionHistoryPage(historyService: fakeService)),
      );
      await tester.pumpAndSettle();

      // Header, dynamic count, and 3 cards visible on screen.
      expect(find.text('Prediction History'), findsOneWidget);
      expect(find.text('Dead Heart'), findsOneWidget);
      expect(find.text('White Head'), findsOneWidget);
      expect(find.text('Healthy Rice'), findsOneWidget);
      expect(find.textContaining('Confidence: 98.2%'), findsOneWidget);
      expect(find.textContaining('2026-12-27 00:51'), findsOneWidget);
      expect(find.text('Total History: 3', findRichText: true), findsOneWidget);
      expect(find.byIcon(Icons.delete_outline_rounded), findsNWidgets(3));

      // Verify all 3 cards fit cleanly within viewport height.
      final thirdCardRect = tester.getRect(find.text('Healthy Rice'));
      expect(thirdCardRect.bottom, lessThan(846));

      // Switch to Sinhala and Tamil.
      await tester.tap(find.byKey(const ValueKey('lang_sinhala')));
      await tester.pumpAndSettle();
      expect(find.text('අනාවැකි ඉතිහාසය'), findsOneWidget);
      expect(find.text('මුළු ඉතිහාසය: 3', findRichText: true), findsOneWidget);

      await tester.tap(find.byKey(const ValueKey('lang_tamil')));
      await tester.pumpAndSettle();
      expect(find.text('கணிப்பு வரலாறு'), findsOneWidget);
      expect(find.text('மொத்த வரலாறு: 3', findRichText: true), findsOneWidget);

      await tester.tap(find.byKey(const ValueKey('lang_english')));
      await tester.pumpAndSettle();

      // Cancel delete keeps record.
      await tester.tap(find.byIcon(Icons.delete_outline_rounded).first);
      await tester.pumpAndSettle();
      expect(find.text('Delete Prediction?'), findsOneWidget);
      await tester.tap(find.text('Cancel'));
      await tester.pumpAndSettle();
      expect(fakeService.deletedIds, isEmpty);
      expect(find.text('Dead Heart'), findsOneWidget);

      // Confirm delete removes only selected record and updates count.
      await tester.tap(find.byIcon(Icons.delete_outline_rounded).first);
      await tester.pumpAndSettle();
      await tester.tap(find.text('Delete'));
      await tester.pumpAndSettle();

      expect(fakeService.deletedIds, equals(['1']));
      expect(find.text('Dead Heart'), findsNothing);
      expect(find.text('White Head'), findsOneWidget);
      expect(find.text('Healthy Rice'), findsOneWidget);
      expect(find.text('Total History: 2', findRichText: true), findsOneWidget);
      expect(find.text('Prediction deleted successfully.'), findsOneWidget);
    },
  );

  testWidgets('Shows error SnackBar and keeps record when deletion fails', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(360, 640);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final fakeService = _FakePredictionHistoryService(_sampleEntries())
      ..failDelete = true;

    await tester.pumpWidget(
      MaterialApp(
        home: PredictionHistoryPage(
          initialLanguage: AppLanguage.english,
          historyService: fakeService,
        ),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.byIcon(Icons.delete_outline_rounded).first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Delete'));
    await tester.pumpAndSettle();

    expect(find.text('Dead Heart'), findsOneWidget);
    expect(find.text('Total History: 3', findRichText: true), findsOneWidget);
    expect(find.textContaining('Could not delete prediction'), findsOneWidget);
  });
}

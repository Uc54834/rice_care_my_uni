import 'package:flutter/material.dart';

import '../services/prediction_history_service.dart';
import '../theme/app_theme.dart';

class PredictionHistoryPage extends StatefulWidget {
  const PredictionHistoryPage({super.key});

  @override
  State<PredictionHistoryPage> createState() => _PredictionHistoryPageState();
}

class _PredictionHistoryPageState extends State<PredictionHistoryPage> {
  static const _pageSize = 25;

  final PredictionHistoryService _historyService = PredictionHistoryService();
  final List<PredictionHistoryEntry> _entries = [];
  bool _isLoading = true;
  bool _isLoadingMore = false;
  bool _hasMore = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _loadHistory(refresh: true);
  }

  Future<void> _loadHistory({bool refresh = false}) async {
    if (_isLoadingMore || (!refresh && !_hasMore)) return;
    if (refresh) {
      setState(() {
        _isLoading = true;
        _error = null;
      });
    } else {
      setState(() => _isLoadingMore = true);
    }

    try {
      final offset = refresh ? 0 : _entries.length;
      final batch = await _historyService.fetchPredictions(
        offset: offset,
        limit: _pageSize,
      );
      if (!mounted) return;

      setState(() {
        if (refresh) _entries.clear();
        _entries.addAll(batch);
        _hasMore = batch.length == _pageSize;
        _error = null;
      });
    } catch (error) {
      if (!mounted) return;
      setState(() => _error = error.toString());
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
          _isLoadingMore = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Prediction History')),
      body: _isLoading && _entries.isEmpty
          ? const Center(
              child: CircularProgressIndicator(color: AppTheme.primaryGreen),
            )
          : _error != null && _entries.isEmpty
          ? _HistoryError(
              message: _error!,
              onRetry: () => _loadHistory(refresh: true),
            )
          : RefreshIndicator(
              color: AppTheme.primaryGreen,
              onRefresh: () => _loadHistory(refresh: true),
              child: _entries.isEmpty
                  ? ListView(
                      physics: const AlwaysScrollableScrollPhysics(),
                      children: const [
                        SizedBox(height: 150),
                        Icon(
                          Icons.history,
                          size: 64,
                          color: AppTheme.primaryGreen,
                        ),
                        SizedBox(height: 16),
                        Center(
                          child: Text('Your predictions will appear here.'),
                        ),
                      ],
                    )
                  : ListView.builder(
                      padding: const EdgeInsets.all(16),
                      physics: const AlwaysScrollableScrollPhysics(),
                      itemCount:
                          _entries.length +
                          (_hasMore || _isLoadingMore ? 1 : 0),
                      itemBuilder: (context, index) {
                        if (index == _entries.length) {
                          return Padding(
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            child: Center(
                              child: _isLoadingMore
                                  ? const CircularProgressIndicator(
                                      color: AppTheme.primaryGreen,
                                    )
                                  : OutlinedButton(
                                      onPressed: _error == null
                                          ? _loadHistory
                                          : () => _loadHistory(refresh: true),
                                      child: Text(
                                        _error == null
                                            ? 'Load more'
                                            : 'Retry loading',
                                      ),
                                    ),
                            ),
                          );
                        }
                        final entry = _entries[index];
                        return _PredictionHistoryCard(
                          key: ValueKey(entry.id),
                          entry: entry,
                          historyService: _historyService,
                        );
                      },
                    ),
            ),
    );
  }
}

class _PredictionHistoryCard extends StatefulWidget {
  final PredictionHistoryEntry entry;
  final PredictionHistoryService historyService;

  const _PredictionHistoryCard({
    super.key,
    required this.entry,
    required this.historyService,
  });

  @override
  State<_PredictionHistoryCard> createState() => _PredictionHistoryCardState();
}

class _PredictionHistoryCardState extends State<_PredictionHistoryCard> {
  late Future<String> _signedUrl;

  @override
  void initState() {
    super.initState();
    _refreshSignedUrl();
  }

  void _refreshSignedUrl() {
    _signedUrl = widget.historyService.createImageSignedUrl(
      widget.entry.imagePath,
    );
  }

  String _formatDate(DateTime value) {
    final date = value.toLocal();
    String twoDigits(int number) => number.toString().padLeft(2, '0');
    return '${date.year}-${twoDigits(date.month)}-${twoDigits(date.day)} '
        '${twoDigits(date.hour)}:${twoDigits(date.minute)}';
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 14),
      color: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: const BorderSide(color: AppTheme.borderGreen),
      ),
      clipBehavior: Clip.antiAlias,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              width: 104,
              height: 112,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: FutureBuilder<String>(
                  future: _signedUrl,
                  builder: (context, snapshot) {
                    if (snapshot.hasError) {
                      return _ImageLoadError(
                        onRetry: () => setState(_refreshSignedUrl),
                      );
                    }
                    if (!snapshot.hasData) {
                      return const Center(
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: AppTheme.primaryGreen,
                        ),
                      );
                    }
                    return Image.network(
                      snapshot.data!,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) =>
                          _ImageLoadError(
                            onRetry: () => setState(_refreshSignedUrl),
                          ),
                    );
                  },
                ),
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.entry.disease,
                    style: const TextStyle(
                      color: AppTheme.darkGreen,
                      fontSize: 17,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 7),
                  Text(
                    'Confidence: ${widget.entry.confidence.toStringAsFixed(1)}%',
                    style: const TextStyle(color: AppTheme.textSecondary),
                  ),
                  const SizedBox(height: 7),
                  Text(
                    _formatDate(widget.entry.createdAt),
                    style: const TextStyle(
                      color: AppTheme.textSecondary,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ImageLoadError extends StatelessWidget {
  final VoidCallback onRetry;

  const _ImageLoadError({required this.onRetry});

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: AppTheme.lightGreen,
      child: Center(
        child: IconButton(
          tooltip: 'Retry loading image',
          onPressed: onRetry,
          icon: const Icon(Icons.refresh, color: AppTheme.primaryGreen),
        ),
      ),
    );
  }
}

class _HistoryError extends StatelessWidget {
  final String message;
  final VoidCallback onRetry;

  const _HistoryError({required this.message, required this.onRetry});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.cloud_off, size: 54, color: AppTheme.errorRed),
            const SizedBox(height: 12),
            const Text(
              'Could not load prediction history.',
              textAlign: TextAlign.center,
              style: TextStyle(fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 8),
            Text(
              message,
              textAlign: TextAlign.center,
              style: const TextStyle(color: AppTheme.textSecondary),
            ),
            const SizedBox(height: 16),
            ElevatedButton(onPressed: onRetry, child: const Text('Retry')),
          ],
        ),
      ),
    );
  }
}

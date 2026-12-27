import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../services/prediction_history_service.dart';
import '../theme/app_theme.dart';
import '../widgets/app_language_selector.dart';
import '../widgets/login_decorations.dart';

class _PredictionHistoryCopy {
  final String title;
  final String totalHistoryPrefix;
  final String confidenceLabel;
  final String backTooltip;
  final String deleteTooltip;
  final String retryImageTooltip;
  final String deleteDialogTitle;
  final String deleteDialogBody;
  final String cancelButton;
  final String deleteButton;
  final String deletedSuccess;
  final String deleteFailedPrefix;
  final String loadingLabel;
  final String emptyTitle;
  final String emptySubtitle;
  final String loadErrorTitle;
  final String retryButton;
  final String loadMoreButton;
  final String retryLoadingButton;
  final Map<String, String> diseaseNames;

  const _PredictionHistoryCopy({
    required this.title,
    required this.totalHistoryPrefix,
    required this.confidenceLabel,
    required this.backTooltip,
    required this.deleteTooltip,
    required this.retryImageTooltip,
    required this.deleteDialogTitle,
    required this.deleteDialogBody,
    required this.cancelButton,
    required this.deleteButton,
    required this.deletedSuccess,
    required this.deleteFailedPrefix,
    required this.loadingLabel,
    required this.emptyTitle,
    required this.emptySubtitle,
    required this.loadErrorTitle,
    required this.retryButton,
    required this.loadMoreButton,
    required this.retryLoadingButton,
    required this.diseaseNames,
  });

  String localizedDisease(String rawDisease) =>
      diseaseNames[rawDisease] ?? rawDisease;

  static _PredictionHistoryCopy forLanguage(AppLanguage language) {
    switch (language) {
      case AppLanguage.sinhala:
        return const _PredictionHistoryCopy(
          title: 'අනාවැකි ඉතිහාසය',
          totalHistoryPrefix: 'මුළු ඉතිහාසය',
          confidenceLabel: 'විශ්වාසය',
          backTooltip: 'ආපසු',
          deleteTooltip: 'මකන්න',
          retryImageTooltip: 'ඡායාරූපය නැවත පූරණය කරන්න',
          deleteDialogTitle: 'අනාවැකිය මකන්නද?',
          deleteDialogBody: 'මෙම අනාවැකි වාර්තාව ඉතිහාසයෙන් ස්ථිරවම ඉවත් කෙරේ. මෙම ක්‍රියාව ආපසු හැරවිය නොහැක.',
          cancelButton: 'අවලංගු කරන්න',
          deleteButton: 'මකන්න',
          deletedSuccess: 'අනාවැකි වාර්තාව මකන ලදී.',
          deleteFailedPrefix: 'වාර්තාව මැකීමට නොහැකි විය',
          loadingLabel: 'ඉතිහාසය පූරණය වේ...',
          emptyTitle: 'අනාවැකි ඉතිහාසයක් නොමැත',
          emptySubtitle: 'ඔබගේ අනාවැකි මෙහි දිස්වනු ඇත.',
          loadErrorTitle: 'අනාවැකි ඉතිහාසය පූරණය කළ නොහැකි විය.',
          retryButton: 'නැවත උත්සාහ කරන්න',
          loadMoreButton: 'තවත් පූරණය කරන්න',
          retryLoadingButton: 'නැවත පූරණය කරන්න',
          diseaseNames: {
            'Dead Heart': 'මළ හදවත (Dead Heart)',
            'White Head': 'සුදු කරල් (White Head)',
            'Neck Blast': 'කරල් බෙල්ල කුණුවීම (Neck Blast)',
            'Healthy Rice': 'නිරෝගී වී ශාකය',
          },
        );
      case AppLanguage.tamil:
        return const _PredictionHistoryCopy(
          title: 'கணிப்பு வரலாறு',
          totalHistoryPrefix: 'மொத்த வரலாறு',
          confidenceLabel: 'நம்பிக்கை',
          backTooltip: 'பின்னால்',
          deleteTooltip: 'நீக்கு',
          retryImageTooltip: 'படத்தை மீண்டும் ஏற்றவும்',
          deleteDialogTitle: 'கணிப்பை நீக்கவா?',
          deleteDialogBody: 'இந்தக் கணிப்புப் பதிவு உங்கள் வரலாற்றிலிருந்து நிரந்தரமாக நீக்கப்படும். இதை மாற்ற முடியாது.',
          cancelButton: 'ரத்து செய்',
          deleteButton: 'நீக்கு',
          deletedSuccess: 'கணிப்புப் பதிவு நீக்கப்பட்டது.',
          deleteFailedPrefix: 'பதிவை நீக்க முடியவில்லை',
          loadingLabel: 'வரலாறு ஏற்றப்படுகிறது...',
          emptyTitle: 'கணிப்பு வரலாறு இல்லை',
          emptySubtitle: 'உங்கள் கணிப்புகள் இங்கே தோன்றும்.',
          loadErrorTitle: 'கணிப்பு வரலாற்றை ஏற்ற முடியவில்லை.',
          retryButton: 'மீண்டும் முயற்சிக்கவும்',
          loadMoreButton: 'மேலும் ஏற்றுக',
          retryLoadingButton: 'மீண்டும் ஏற்றுக',
          diseaseNames: {
            'Dead Heart': 'தண்டுத் துளைப்பான் (Dead Heart)',
            'White Head': 'வெண்கதிர் (White Head)',
            'Neck Blast': 'கழுத்து வெடிப்பு (Neck Blast)',
            'Healthy Rice': 'ஆரோக்கியமான நெல்',
          },
        );
      case AppLanguage.english:
        return const _PredictionHistoryCopy(
          title: 'Prediction History',
          totalHistoryPrefix: 'Total History',
          confidenceLabel: 'Confidence',
          backTooltip: 'Back',
          deleteTooltip: 'Delete',
          retryImageTooltip: 'Retry loading image',
          deleteDialogTitle: 'Delete Prediction?',
          deleteDialogBody: 'This prediction record will be permanently removed from your history. This action cannot be undone.',
          cancelButton: 'Cancel',
          deleteButton: 'Delete',
          deletedSuccess: 'Prediction deleted successfully.',
          deleteFailedPrefix: 'Could not delete prediction',
          loadingLabel: 'Loading prediction history...',
          emptyTitle: 'No Predictions Yet',
          emptySubtitle: 'Your predictions will appear here.',
          loadErrorTitle: 'Could not load prediction history.',
          retryButton: 'Retry',
          loadMoreButton: 'Load more',
          retryLoadingButton: 'Retry loading',
          diseaseNames: {
            'Dead Heart': 'Dead Heart',
            'White Head': 'White Head',
            'Neck Blast': 'Neck Blast',
            'Healthy Rice': 'Healthy Rice',
          },
        );
    }
  }
}

class PredictionHistoryPage extends StatefulWidget {
  final AppLanguage initialLanguage;
  final PredictionHistoryService? historyService;

  const PredictionHistoryPage({
    super.key,
    this.initialLanguage = AppLanguage.english,
    this.historyService,
  });

  @override
  State<PredictionHistoryPage> createState() => _PredictionHistoryPageState();
}

class _PredictionHistoryPageState extends State<PredictionHistoryPage> {
  static const _pageSize = 25;

  late final PredictionHistoryService _historyService;
  final List<PredictionHistoryEntry> _entries = [];
  final Set<String> _deletingIds = {};

  late AppLanguage _selectedLanguage;
  int? _totalCount;
  bool _isLoading = true;
  bool _isLoadingMore = false;
  bool _hasMore = true;
  String? _error;

  _PredictionHistoryCopy get _copy =>
      _PredictionHistoryCopy.forLanguage(_selectedLanguage);

  int get _displayedTotalCount => _totalCount ?? _entries.length;

  @override
  void initState() {
    super.initState();
    _historyService = widget.historyService ?? PredictionHistoryService();
    _selectedLanguage = widget.initialLanguage;
    _loadHistory(refresh: true);
  }

  void _onLanguageSelected(AppLanguage language) {
    if (_selectedLanguage == language) return;
    setState(() => _selectedLanguage = language);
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
      if (refresh) {
        final results = await Future.wait<Object>([
          _historyService.fetchPredictions(offset: offset, limit: _pageSize),
          _historyService.fetchPredictionCount().catchError((_) => -1),
        ]);
        if (!mounted) return;

        final batch = results[0] as List<PredictionHistoryEntry>;
        final count = results[1] as int;
        setState(() {
          _entries
            ..clear()
            ..addAll(batch);
          _hasMore = batch.length == _pageSize;
          _totalCount = count >= 0 ? count : batch.length;
          _error = null;
        });
      } else {
        final batch = await _historyService.fetchPredictions(
          offset: offset,
          limit: _pageSize,
        );
        if (!mounted) return;

        setState(() {
          _entries.addAll(batch);
          _hasMore = batch.length == _pageSize;
          if (_totalCount == null || _entries.length > _totalCount!) {
            _totalCount = _entries.length;
          }
          _error = null;
        });
      }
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

  String _formatDate(DateTime value) {
    final date = value.toLocal();
    String twoDigits(int number) => number.toString().padLeft(2, '0');
    return '${date.year}-${twoDigits(date.month)}-${twoDigits(date.day)} '
        '${twoDigits(date.hour)}:${twoDigits(date.minute)}';
  }

  Future<void> _confirmAndDelete(PredictionHistoryEntry entry) async {
    if (_deletingIds.contains(entry.id)) return;
    final copy = _copy;
    final diseaseName = copy.localizedDisease(entry.disease);
    final formattedDate = _formatDate(entry.createdAt);

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        contentPadding: const EdgeInsets.fromLTRB(24, 24, 24, 12),
        actionsPadding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 52,
              height: 52,
              decoration: BoxDecoration(
                color: const Color(0xFFFDECEC),
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Icon(
                Icons.delete_outline_rounded,
                color: Color(0xFFD93025),
                size: 28,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              copy.deleteDialogTitle,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w800,
                color: AppTheme.darkGreen,
              ),
            ),
            const SizedBox(height: 10),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              decoration: BoxDecoration(
                color: AppTheme.softGreenTint,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: AppTheme.borderGreen),
              ),
              child: Column(
                children: [
                  Text(
                    diseaseName,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 14.5,
                      fontWeight: FontWeight.w700,
                      color: AppTheme.darkGreen,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    formattedDate,
                    style: const TextStyle(
                      fontSize: 12.5,
                      color: AppTheme.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            Text(
              copy.deleteDialogBody,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 13.5,
                color: AppTheme.textSecondary,
                height: 1.4,
              ),
            ),
          ],
        ),
        actions: [
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: () => Navigator.pop(dialogContext, false),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: AppTheme.darkGreen,
                    side: const BorderSide(color: AppTheme.borderGreen),
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: Text(
                    copy.cancelButton,
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: ElevatedButton(
                  onPressed: () => Navigator.pop(dialogContext, true),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFD93025),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: Text(
                    copy.deleteButton,
                    style: const TextStyle(fontWeight: FontWeight.w700),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );

    if (confirmed != true || !mounted) return;
    await _deleteEntry(entry);
  }

  Future<void> _deleteEntry(PredictionHistoryEntry entry) async {
    setState(() => _deletingIds.add(entry.id));

    try {
      await _historyService.deletePrediction(entry.id);
      if (!mounted) return;

      setState(() {
        _entries.removeWhere((item) => item.id == entry.id);
        final currentTotal = _totalCount;
        if (currentTotal != null && currentTotal > 0) {
          _totalCount = currentTotal - 1;
        } else {
          _totalCount = _entries.length;
        }
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Row(
            children: [
              const Icon(
                Icons.check_circle_outline_rounded,
                color: Colors.white,
                size: 20,
              ),
              const SizedBox(width: 10),
              Expanded(child: Text(_copy.deletedSuccess)),
            ],
          ),
          backgroundColor: AppTheme.primaryGreen,
        ),
      );
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Row(
            children: [
              const Icon(Icons.error_outline, color: Colors.white, size: 20),
              const SizedBox(width: 10),
              Expanded(child: Text('${_copy.deleteFailedPrefix}: $error')),
            ],
          ),
          backgroundColor: AppTheme.errorRed,
        ),
      );
    } finally {
      if (mounted) {
        setState(() => _deletingIds.remove(entry.id));
      }
    }
  }

  Widget _buildHeader(
    double topInset,
    _PredictionHistoryCopy copy,
    bool isCompact,
  ) {
    return Padding(
      padding: EdgeInsets.fromLTRB(6, topInset + 4, 16, 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Top row: Back button + existing RiceCare logo + brand name.
          Row(
            children: [
              IconButton(
                tooltip: copy.backTooltip,
                onPressed: () => Navigator.maybePop(context),
                icon: const Icon(
                  Icons.arrow_back_rounded,
                  color: AppTheme.darkGreen,
                  size: 26,
                ),
              ),
              SizedBox(
                width: 34,
                height: 34,
                child: MultiplyBlend(
                  child: Image.asset(
                    'assets/images/ricecare_logo.png',
                    fit: BoxFit.contain,
                    filterQuality: FilterQuality.high,
                  ),
                ),
              ),
              const SizedBox(width: 6),
              const Flexible(
                child: Text(
                  'RiceCare',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 19,
                    fontWeight: FontWeight.w800,
                    color: AppTheme.darkGreen,
                    letterSpacing: -0.3,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: isCompact ? 8 : 12),

          // Title row + existing English / Sinhala / Tamil language selector.
          Padding(
            padding: const EdgeInsets.only(left: 12),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(
                  child: Text(
                    copy.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: isCompact ? 21 : 25,
                      fontWeight: FontWeight.w900,
                      color: const Color(0xFF0E4D1B),
                      letterSpacing: -0.4,
                      height: 1.15,
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                AppLanguageSelector(
                  selectedLanguage: _selectedLanguage,
                  onSelected: _onLanguageSelected,
                ),
              ],
            ),
          ),
          SizedBox(height: isCompact ? 10 : 12),

          // Total history summary pill.
          Padding(
            padding: const EdgeInsets.only(left: 12),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: const Color(0xFFE1F1E3),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(
                    Icons.history_rounded,
                    size: 18,
                    color: AppTheme.darkGreen,
                  ),
                  const SizedBox(width: 7),
                  RichText(
                    text: TextSpan(
                      style: TextStyle(
                        fontSize: isCompact ? 13 : 14,
                        color: const Color(0xFF1D3F24),
                      ),
                      children: [
                        TextSpan(
                          text: '${copy.totalHistoryPrefix}: ',
                          style: const TextStyle(fontWeight: FontWeight.w500),
                        ),
                        TextSpan(
                          text: _isLoading && _entries.isEmpty
                              ? '—'
                              : '$_displayedTotalCount',
                          style: const TextStyle(
                            fontWeight: FontWeight.w800,
                            color: Color(0xFF0E4D1B),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBody(_PredictionHistoryCopy copy, bool isCompact) {
    if (_isLoading && _entries.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const CircularProgressIndicator(color: AppTheme.primaryGreen),
              const SizedBox(height: 14),
              Text(
                copy.loadingLabel,
                style: const TextStyle(
                  color: AppTheme.textSecondary,
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      );
    }

    if (_error != null && _entries.isEmpty) {
      return _HistoryError(
        title: copy.loadErrorTitle,
        message: _error!,
        retryLabel: copy.retryButton,
        onRetry: () => _loadHistory(refresh: true),
      );
    }

    return RefreshIndicator(
      color: AppTheme.primaryGreen,
      onRefresh: () => _loadHistory(refresh: true),
      child: _entries.isEmpty
          ? ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsets.symmetric(horizontal: 24),
              children: [
                SizedBox(height: isCompact ? 64 : 110),
                Center(
                  child: Container(
                    width: 84,
                    height: 84,
                    decoration: BoxDecoration(
                      color: AppTheme.lightGreen,
                      shape: BoxShape.circle,
                      border: Border.all(color: AppTheme.borderGreen),
                    ),
                    child: const Icon(
                      Icons.history_rounded,
                      size: 44,
                      color: AppTheme.primaryGreen,
                    ),
                  ),
                ),
                const SizedBox(height: 18),
                Text(
                  copy.emptyTitle,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: AppTheme.darkGreen,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  copy.emptySubtitle,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 14,
                    color: AppTheme.textSecondary,
                  ),
                ),
              ],
            )
          : ListView.builder(
              padding: const EdgeInsets.fromLTRB(18, 6, 18, 22),
              physics: const AlwaysScrollableScrollPhysics(),
              itemCount: _entries.length + (_hasMore || _isLoadingMore ? 1 : 0),
              itemBuilder: (context, index) {
                if (index == _entries.length) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    child: Center(
                      child: _isLoadingMore
                          ? const CircularProgressIndicator(
                              color: AppTheme.primaryGreen,
                            )
                          : OutlinedButton.icon(
                              onPressed: _error == null
                                  ? _loadHistory
                                  : () => _loadHistory(refresh: true),
                              style: OutlinedButton.styleFrom(
                                foregroundColor: AppTheme.darkGreen,
                                backgroundColor: Colors.white,
                                side: const BorderSide(
                                  color: AppTheme.primaryGreen,
                                ),
                                shape: const StadiumBorder(),
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 20,
                                  vertical: 11,
                                ),
                              ),
                              icon: const Icon(
                                Icons.expand_more_rounded,
                                size: 20,
                              ),
                              label: Text(
                                _error == null
                                    ? copy.loadMoreButton
                                    : copy.retryLoadingButton,
                                style: const TextStyle(
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                    ),
                  );
                }

                final entry = _entries[index];
                return _PredictionHistoryCard(
                  key: ValueKey(entry.id),
                  entry: entry,
                  copy: copy,
                  formattedDate: _formatDate(entry.createdAt),
                  isDeleting: _deletingIds.contains(entry.id),
                  isCompact: isCompact,
                  historyService: _historyService,
                  onDelete: () => _confirmAndDelete(entry),
                );
              },
            ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final copy = _copy;
    final mediaPadding = MediaQuery.paddingOf(context);
    final screenWidth = MediaQuery.sizeOf(context).width;
    final isCompact = screenWidth < 360;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark.copyWith(
        statusBarColor: Colors.transparent,
        systemNavigationBarColor: const Color(0xFF127024),
        systemNavigationBarIconBrightness: Brightness.light,
      ),
      child: Scaffold(
        backgroundColor: const Color(0xFFF6FBF6),
        body: DecoratedBox(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Color(0xFFF9FCF9), Color(0xFFF2F8F3), Color(0xFFEAF4EC)],
            ),
          ),
          child: Stack(
            children: [
              // Subtle soft-green decorative curve across the top-right corner.
              const Positioned(
                top: 0,
                left: 0,
                right: 0,
                height: 175,
                child: IgnorePointer(
                  child: CustomPaint(painter: _HistoryHeaderCurvePainter()),
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _buildHeader(mediaPadding.top, copy, isCompact),
                  Expanded(
                    child: Center(
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 560),
                        child: _buildBody(copy, isCompact),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        bottomNavigationBar: Container(
          height: mediaPadding.bottom > 0 ? mediaPadding.bottom : 0,
          color: const Color(0xFF127024),
        ),
      ),
    );
  }
}

class _PredictionHistoryCard extends StatefulWidget {
  final PredictionHistoryEntry entry;
  final _PredictionHistoryCopy copy;
  final String formattedDate;
  final bool isDeleting;
  final bool isCompact;
  final PredictionHistoryService historyService;
  final VoidCallback onDelete;

  const _PredictionHistoryCard({
    super.key,
    required this.entry,
    required this.copy,
    required this.formattedDate,
    required this.isDeleting,
    required this.isCompact,
    required this.historyService,
    required this.onDelete,
  });

  @override
  State<_PredictionHistoryCard> createState() => _PredictionHistoryCardState();
}

class _PredictionHistoryCardState extends State<_PredictionHistoryCard> {
  Future<String>? _signedUrlFuture;

  @override
  void initState() {
    super.initState();
    _initSignedUrl();
  }

  @override
  void didUpdateWidget(covariant _PredictionHistoryCard oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.entry.imagePath != widget.entry.imagePath) {
      _initSignedUrl();
    }
  }

  void _initSignedUrl() {
    final path = widget.entry.imagePath.trim();
    if (path.isEmpty) {
      _signedUrlFuture = null;
      return;
    }
    _signedUrlFuture = widget.historyService.createImageSignedUrl(path);
  }

  void _retryImage() {
    setState(_initSignedUrl);
  }

  @override
  Widget build(BuildContext context) {
    final thumbnailSize = widget.isCompact ? 86.0 : 102.0;
    final diseaseName = widget.copy.localizedDisease(widget.entry.disease);

    return Container(
      margin: EdgeInsets.only(bottom: widget.isCompact ? 12 : 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0xFFE3EEE5)),
        boxShadow: [
          BoxShadow(
            color: AppTheme.darkGreen.withValues(alpha: 0.055),
            blurRadius: 14,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Padding(
        padding: EdgeInsets.all(widget.isCompact ? 10 : 12),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Original uploaded or captured prediction image thumbnail.
            SizedBox(
              width: thumbnailSize,
              height: thumbnailSize,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(14),
                child: _signedUrlFuture == null
                    ? _ImagePlaceholder(
                        tooltip: widget.copy.retryImageTooltip,
                        onRetry: null,
                      )
                    : FutureBuilder<String>(
                        future: _signedUrlFuture,
                        builder: (context, snapshot) {
                          if (snapshot.hasError) {
                            return _ImagePlaceholder(
                              tooltip: widget.copy.retryImageTooltip,
                              onRetry: _retryImage,
                            );
                          }
                          if (!snapshot.hasData) {
                            return const ColoredBox(
                              color: AppTheme.lightGreen,
                              child: Center(
                                child: SizedBox(
                                  width: 22,
                                  height: 22,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2.2,
                                    color: AppTheme.primaryGreen,
                                  ),
                                ),
                              ),
                            );
                          }
                          return Image.network(
                            snapshot.data!,
                            fit: BoxFit.cover,
                            loadingBuilder: (context, child, loadingProgress) {
                              if (loadingProgress == null) return child;
                              return const ColoredBox(
                                color: AppTheme.lightGreen,
                                child: Center(
                                  child: SizedBox(
                                    width: 22,
                                    height: 22,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2.2,
                                      color: AppTheme.primaryGreen,
                                    ),
                                  ),
                                ),
                              );
                            },
                            errorBuilder: (context, error, stackTrace) =>
                                _ImagePlaceholder(
                                  tooltip: widget.copy.retryImageTooltip,
                                  onRetry: _retryImage,
                                ),
                          );
                        },
                      ),
              ),
            ),
            SizedBox(width: widget.isCompact ? 11 : 14),

            // Disease name, confidence, and date/time details.
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    diseaseName,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: const Color(0xFF0E4D1B),
                      fontSize: widget.isCompact ? 16 : 18.5,
                      fontWeight: FontWeight.w800,
                      letterSpacing: -0.25,
                      height: 1.2,
                    ),
                  ),
                  SizedBox(height: widget.isCompact ? 6 : 9),
                  Row(
                    children: [
                      const Icon(
                        Icons.track_changes_rounded,
                        size: 16,
                        color: Color(0xFF3E5643),
                      ),
                      const SizedBox(width: 6),
                      Flexible(
                        child: Text(
                          '${widget.copy.confidenceLabel}: '
                          '${widget.entry.confidence.toStringAsFixed(1)}%',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: widget.isCompact ? 13 : 14.5,
                            fontWeight: FontWeight.w500,
                            color: const Color(0xFF354B39),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      const Icon(
                        Icons.calendar_today_outlined,
                        size: 15,
                        color: Color(0xFF3E5643),
                      ),
                      const SizedBox(width: 6),
                      Flexible(
                        child: Text(
                          widget.formattedDate,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: widget.isCompact ? 12 : 13.5,
                            color: const Color(0xFF4A604F),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),

            // Red outlined delete button on the right.
            Tooltip(
              message: widget.copy.deleteTooltip,
              child: Material(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
                child: InkWell(
                  onTap: widget.isDeleting ? null : widget.onDelete,
                  borderRadius: BorderRadius.circular(10),
                  splashColor: const Color(0xFFFDECEC),
                  highlightColor: const Color(0xFFFDECEC),
                  child: Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(
                        color: widget.isDeleting
                            ? const Color(0xFFEBA8A3)
                            : const Color(0xFFD93025),
                        width: 1.3,
                      ),
                    ),
                    child: Center(
                      child: widget.isDeleting
                          ? const SizedBox(
                              width: 18,
                              height: 18,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: Color(0xFFD93025),
                              ),
                            )
                          : const Icon(
                              Icons.delete_outline_rounded,
                              color: Color(0xFFD93025),
                              size: 22,
                            ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ImagePlaceholder extends StatelessWidget {
  final String tooltip;
  final VoidCallback? onRetry;

  const _ImagePlaceholder({required this.tooltip, required this.onRetry});

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: AppTheme.lightGreen,
      child: Center(
        child: onRetry == null
            ? const Icon(
                Icons.image_not_supported_outlined,
                color: AppTheme.primaryGreen,
                size: 30,
              )
            : IconButton(
                tooltip: tooltip,
                onPressed: onRetry,
                icon: const Icon(
                  Icons.broken_image_outlined,
                  color: AppTheme.primaryGreen,
                  size: 28,
                ),
              ),
      ),
    );
  }
}

class _HistoryError extends StatelessWidget {
  final String title;
  final String message;
  final String retryLabel;
  final VoidCallback onRetry;

  const _HistoryError({
    required this.title,
    required this.message,
    required this.retryLabel,
    required this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Container(
          padding: const EdgeInsets.all(22),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: AppTheme.borderGreen),
            boxShadow: [
              BoxShadow(
                color: AppTheme.darkGreen.withValues(alpha: 0.05),
                blurRadius: 14,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.cloud_off_rounded,
                size: 50,
                color: AppTheme.errorRed,
              ),
              const SizedBox(height: 12),
              Text(
                title,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: AppTheme.darkGreen,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                message,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 13.5,
                  color: AppTheme.textSecondary,
                ),
              ),
              const SizedBox(height: 18),
              ElevatedButton(onPressed: onRetry, child: Text(retryLabel)),
            ],
          ),
        ),
      ),
    );
  }
}

/// Subtle sweeping light-green curve in the top-right header area.
class _HistoryHeaderCurvePainter extends CustomPainter {
  const _HistoryHeaderCurvePainter();

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    final path = Path()
      ..moveTo(w * 0.25, 0)
      ..lineTo(w, 0)
      ..lineTo(w, h * 0.92)
      ..cubicTo(w * 0.80, h * 0.72, w * 0.64, h * 0.62, w * 0.44, h * 0.36)
      ..quadraticBezierTo(w * 0.33, h * 0.22, w * 0.25, 0)
      ..close();

    final paint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topRight,
        end: Alignment.bottomLeft,
        colors: [
          const Color(0xFFCDE8CF).withValues(alpha: 0.72),
          const Color(0xFFE3F3E5).withValues(alpha: 0.48),
          const Color(0xFFF6FBF6).withValues(alpha: 0.0),
        ],
      ).createShader(Rect.fromLTWH(0, 0, w, h));

    canvas.drawPath(path, paint);

    // Secondary softer wave arc sweeping gently toward the right edge.
    final accentPath = Path()
      ..moveTo(0, h * 0.70)
      ..quadraticBezierTo(w * 0.35, h * 0.76, w * 0.66, h * 0.30)
      ..quadraticBezierTo(w * 0.82, h * 0.06, w, 0)
      ..lineTo(w, h * 0.96)
      ..cubicTo(w * 0.68, h * 0.98, w * 0.35, h * 0.86, 0, h * 0.78)
      ..close();

    final accentPaint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topRight,
        end: Alignment.centerLeft,
        colors: [
          const Color(0xFFBFE2C2).withValues(alpha: 0.35),
          const Color(0xFFF6FBF6).withValues(alpha: 0.0),
        ],
      ).createShader(Rect.fromLTWH(0, 0, w, h));

    canvas.drawPath(accentPath, accentPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

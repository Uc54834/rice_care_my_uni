import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';

import '../services/prediction_history_service.dart';
import '../services/prediction_service.dart';
import '../theme/app_theme.dart';
import '../widgets/app_language_selector.dart';
import '../widgets/login_decorations.dart';
import 'disease_information_page.dart';
import 'prediction_history_page.dart';

class _ResultCopy {
  final String title;
  final String backTooltip;
  final String completedTitle;
  final String predictedDiseaseLabel;
  final String confidenceLabel;
  final String uploadingImage;
  final String savingPrediction;
  final String savedSuccess;
  final String readyToSave;
  final String saveFailedPrefix;
  final String retrySave;
  final String retryUpload;
  final String classProbabilitiesTitle;
  final String viewDiseaseInfo;
  final String predictionHistory;
  final String identifyAnotherImage;
  final Map<String, String> diseaseNames;

  const _ResultCopy({
    required this.title,
    required this.backTooltip,
    required this.completedTitle,
    required this.predictedDiseaseLabel,
    required this.confidenceLabel,
    required this.uploadingImage,
    required this.savingPrediction,
    required this.savedSuccess,
    required this.readyToSave,
    required this.saveFailedPrefix,
    required this.retrySave,
    required this.retryUpload,
    required this.classProbabilitiesTitle,
    required this.viewDiseaseInfo,
    required this.predictionHistory,
    required this.identifyAnotherImage,
    required this.diseaseNames,
  });

  String localizedDisease(String rawDisease) =>
      diseaseNames[rawDisease] ?? rawDisease;

  static _ResultCopy forLanguage(AppLanguage language) {
    switch (language) {
      case AppLanguage.sinhala:
        return const _ResultCopy(
          title: 'අනාවැකි ප්‍රතිඵලය',
          backTooltip: 'ආපසු',
          completedTitle: 'හඳුනාගැනීම සම්පූර්ණයි',
          predictedDiseaseLabel: 'හඳුනාගත් රෝගය',
          confidenceLabel: 'විශ්වාසය',
          uploadingImage: 'මුල් ඡායාරූපය ආරක්ෂිතව උඩුගත වේ...',
          savingPrediction: 'අනාවැකිය ඔබගේ ඉතිහාසයට සුරැකේ...',
          savedSuccess: 'ඡායාරූපය උඩුගත කර අනාවැකිය සුරකින ලදී.',
          readyToSave: 'අනාවැකිය සුරැකීමට සූදානම්.',
          saveFailedPrefix: 'අනාවැකිය තබාගත්තද සුරැකීම අසාර්ථක විය',
          retrySave: 'නැවත සුරකින්න',
          retryUpload: 'නැවත උඩුගත කරන්න',
          classProbabilitiesTitle: 'රෝග සම්භාවිතාවන්',
          viewDiseaseInfo: 'රෝග තොරතුරු බලන්න',
          predictionHistory: 'අනාවැකි ඉතිහාසය',
          identifyAnotherImage: 'වෙනත් ඡායාරූපයක් හඳුනා ගන්න',
          diseaseNames: {
            'Dead Heart': 'මළ හදවත (Dead Heart)',
            'Healthy Rice': 'නිරෝගී වී ශාකය',
            'Neck Blast': 'කරල් බෙල්ල කුණුවීම (Neck Blast)',
            'White Head': 'සුදු කරල් (White Head)',
          },
        );
      case AppLanguage.tamil:
        return const _ResultCopy(
          title: 'கணிப்பு முடிவு',
          backTooltip: 'பின்னால்',
          completedTitle: 'கண்டறிதல் நிறைவடைந்தது',
          predictedDiseaseLabel: 'கண்டறியப்பட்ட நோய்',
          confidenceLabel: 'நம்பிக்கை',
          uploadingImage: 'மூலப் படம் பாதுகாப்பாகப் பதிவேற்றப்படுகிறது...',
          savingPrediction: 'கணிப்பு உங்கள் வரலாற்றில் சேமிக்கப்படுகிறது...',
          savedSuccess: 'படம் பதிவேற்றப்பட்டு கணிப்பு சேமிக்கப்பட்டது.',
          readyToSave: 'கணிப்பு சேமிக்கத் தயாராக உள்ளது.',
          saveFailedPrefix: 'கணிப்பு உள்ளது, ஆனால் சேமிப்பு தோல்வியடைந்தது',
          retrySave: 'மீண்டும் சேமி',
          retryUpload: 'மீண்டும் பதிவேற்று',
          classProbabilitiesTitle: 'வகுப்பு நிகழ்தகவுகள்',
          viewDiseaseInfo: 'நோய் தகவலைப் பார்க்கவும்',
          predictionHistory: 'கணிப்பு வரலாறு',
          identifyAnotherImage: 'மற்றொரு படத்தைக் கண்டறியவும்',
          diseaseNames: {
            'Dead Heart': 'தண்டுத் துளைப்பான் (Dead Heart)',
            'Healthy Rice': 'ஆரோக்கியமான நெல்',
            'Neck Blast': 'கழுத்து வெடிப்பு (Neck Blast)',
            'White Head': 'வெண்கதிர் (White Head)',
          },
        );
      case AppLanguage.english:
        return const _ResultCopy(
          title: 'Prediction Result',
          backTooltip: 'Back',
          completedTitle: 'Identification Completed',
          predictedDiseaseLabel: 'Predicted Disease',
          confidenceLabel: 'Confidence',
          uploadingImage: 'Uploading original image securely...',
          savingPrediction: 'Saving prediction to your history...',
          savedSuccess: 'Image uploaded and prediction saved.',
          readyToSave: 'Prediction is ready to save.',
          saveFailedPrefix: 'Prediction is preserved, but saving failed',
          retrySave: 'Retry save',
          retryUpload: 'Retry upload',
          classProbabilitiesTitle: 'Class Probabilities',
          viewDiseaseInfo: 'View Disease Information',
          predictionHistory: 'Prediction History',
          identifyAnotherImage: 'Identify Another Image',
          diseaseNames: {
            'Dead Heart': 'Dead Heart',
            'Healthy Rice': 'Healthy Rice',
            'Neck Blast': 'Neck Blast',
            'White Head': 'White Head',
          },
        );
    }
  }
}

class ResultPage extends StatefulWidget {
  final PredictionResult prediction;
  final XFile image;
  final AppLanguage initialLanguage;

  const ResultPage({
    super.key,
    required this.prediction,
    required this.image,
    this.initialLanguage = AppLanguage.english,
  });

  @override
  State<ResultPage> createState() => _ResultPageState();
}

class _ResultPageState extends State<ResultPage> {
  final PredictionHistoryService _historyService = PredictionHistoryService();

  late AppLanguage _selectedLanguage;
  String? _imagePath;
  String? _saveError;
  bool _isUploading = false;
  bool _imageUploaded = false;
  bool _isSaved = false;

  _ResultCopy get _copy => _ResultCopy.forLanguage(_selectedLanguage);

  @override
  void initState() {
    super.initState();
    _selectedLanguage = widget.initialLanguage;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _savePrediction();
    });
  }

  void _onLanguageSelected(AppLanguage language) {
    if (_selectedLanguage == language) return;
    setState(() => _selectedLanguage = language);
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

  Widget _buildHeader(double topInset, _ResultCopy copy, bool isCompact) {
    return Padding(
      padding: EdgeInsets.fromLTRB(6, topInset + 4, 16, 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Top row: Back icon + existing RiceCare logo + brand name.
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
          SizedBox(height: isCompact ? 4 : 6),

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
                      fontSize: isCompact ? 21 : 24,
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
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final prediction = widget.prediction;
    final copy = _copy;
    final predictedColors = _DiseaseColorScheme.forDisease(prediction.disease);
    final mediaPadding = MediaQuery.paddingOf(context);
    final screenWidth = MediaQuery.sizeOf(context).width;
    final isCompact = screenWidth < 360;
    final horizontalPad = isCompact ? 16.0 : 20.0;
    final imageHeight = isCompact ? 160.0 : 182.0;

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
              colors: [Color(0xFFF9FCF9), Color(0xFFF4FAF4), Color(0xFFECF6EE)],
            ),
          ),
          child: Stack(
            children: [
              // Subtle decorative curved green shape across top-right corner.
              const Positioned(
                top: 0,
                left: 0,
                right: 0,
                height: 170,
                child: IgnorePointer(
                  child: CustomPaint(painter: _ResultHeaderCurvePainter()),
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _buildHeader(mediaPadding.top, copy, isCompact),
                  Expanded(
                    child: SingleChildScrollView(
                      padding: EdgeInsets.fromLTRB(
                        horizontalPad,
                        4,
                        horizontalPad,
                        22,
                      ),
                      child: Center(
                        child: ConstrainedBox(
                          constraints: const BoxConstraints(maxWidth: 520),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              // Actual uploaded or captured prediction image.
                              Container(
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(18),
                                  boxShadow: [
                                    BoxShadow(
                                      color: AppTheme.darkGreen.withValues(
                                        alpha: 0.10,
                                      ),
                                      blurRadius: 16,
                                      offset: const Offset(0, 6),
                                    ),
                                  ],
                                ),
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(18),
                                  child: Image.file(
                                    File(widget.image.path),
                                    height: imageHeight,
                                    width: double.infinity,
                                    fit: BoxFit.cover,
                                    errorBuilder:
                                        (
                                          context,
                                          error,
                                          stackTrace,
                                        ) => Container(
                                          height: imageHeight,
                                          width: double.infinity,
                                          color: AppTheme.lightGreen,
                                          child: const Icon(
                                            Icons.image_not_supported_outlined,
                                            size: 64,
                                            color: AppTheme.primaryGreen,
                                          ),
                                        ),
                                  ),
                                ),
                              ),
                              SizedBox(height: isCompact ? 14 : 16),

                              // Identification Completed status row.
                              Row(
                                children: [
                                  Container(
                                    width: 34,
                                    height: 34,
                                    decoration: const BoxDecoration(
                                      color: Color(0xFFCCEACC),
                                      shape: BoxShape.circle,
                                    ),
                                    child: const Icon(
                                      Icons.check_rounded,
                                      color: Color(0xFF0A6D20),
                                      size: 22,
                                    ),
                                  ),
                                  const SizedBox(width: 10),
                                  Expanded(
                                    child: Text(
                                      copy.completedTitle,
                                      style: TextStyle(
                                        fontSize: isCompact ? 18 : 20,
                                        fontWeight: FontWeight.w800,
                                        color: const Color(0xFF0E4D1B),
                                        letterSpacing: -0.3,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 12),

                              // Dynamically coloured predicted disease card.
                              Container(
                                padding: EdgeInsets.symmetric(
                                  horizontal: isCompact ? 14 : 16,
                                  vertical: isCompact ? 12 : 14,
                                ),
                                decoration: BoxDecoration(
                                  color: predictedColors.background,
                                  borderRadius: BorderRadius.circular(16),
                                  border: Border.all(
                                    color: predictedColors.border,
                                    width: 1.3,
                                  ),
                                ),
                                child: Row(
                                  children: [
                                    Container(
                                      width: isCompact ? 50 : 56,
                                      height: isCompact ? 50 : 56,
                                      decoration: BoxDecoration(
                                        color: predictedColors.iconBackground,
                                        shape: BoxShape.circle,
                                      ),
                                      child: Icon(
                                        Icons.eco_outlined,
                                        color: predictedColors.accent,
                                        size: 30,
                                      ),
                                    ),
                                    Container(
                                      width: 1,
                                      height: isCompact ? 48 : 54,
                                      margin: EdgeInsets.symmetric(
                                        horizontal: isCompact ? 12 : 15,
                                      ),
                                      color: predictedColors.divider,
                                    ),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            copy.predictedDiseaseLabel,
                                            style: TextStyle(
                                              fontSize: 13,
                                              fontWeight: FontWeight.w600,
                                              color:
                                                  predictedColors.subtitleText,
                                            ),
                                          ),
                                          const SizedBox(height: 2),
                                          Text(
                                            copy.localizedDisease(
                                              prediction.disease,
                                            ),
                                            style: TextStyle(
                                              fontSize: isCompact ? 19.5 : 22,
                                              fontWeight: FontWeight.w900,
                                              color: predictedColors.titleText,
                                              letterSpacing: -0.3,
                                              height: 1.15,
                                            ),
                                          ),
                                          const SizedBox(height: 4),
                                          Text(
                                            '${copy.confidenceLabel}: '
                                            '${prediction.confidence.toStringAsFixed(1)}%',
                                            style: TextStyle(
                                              fontSize: isCompact ? 13.5 : 14.5,
                                              fontWeight: FontWeight.w700,
                                              color: predictedColors.titleText,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(height: 12),

                              // Image upload & prediction saved status.
                              _SaveStatus(
                                isUploading: _isUploading,
                                imageUploaded: _imageUploaded,
                                isSaved: _isSaved,
                                error: _saveError,
                                copy: copy,
                                onRetry: _savePrediction,
                              ),
                              const SizedBox(height: 14),

                              // Class probabilities card.
                              Container(
                                padding: EdgeInsets.all(isCompact ? 14 : 16),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(18),
                                  border: Border.all(
                                    color: const Color(0xFFE3EEE5),
                                  ),
                                  boxShadow: [
                                    BoxShadow(
                                      color: AppTheme.darkGreen.withValues(
                                        alpha: 0.055,
                                      ),
                                      blurRadius: 14,
                                      offset: const Offset(0, 4),
                                    ),
                                  ],
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        const Icon(
                                          Icons.analytics_outlined,
                                          size: 21,
                                          color: Color(0xFF137F26),
                                        ),
                                        const SizedBox(width: 8),
                                        Expanded(
                                          child: Text(
                                            copy.classProbabilitiesTitle,
                                            style: TextStyle(
                                              fontSize: isCompact ? 15.5 : 16.5,
                                              fontWeight: FontWeight.w800,
                                              color: const Color(0xFF0E4D1B),
                                              letterSpacing: -0.2,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 12),
                                    for (
                                      var i = 0;
                                      i < prediction.probabilities.length;
                                      i++
                                    ) ...[
                                      _ProbabilityBarRow(
                                        rawDisease:
                                            prediction.probabilities[i].disease,
                                        label: copy.localizedDisease(
                                          prediction.probabilities[i].disease,
                                        ),
                                        probability: prediction
                                            .probabilities[i]
                                            .probability,
                                      ),
                                      if (i <
                                          prediction.probabilities.length - 1)
                                        const SizedBox(height: 8),
                                    ],
                                  ],
                                ),
                              ),
                              const SizedBox(height: 18),

                              // Button 1: View Disease Information.
                              _ResultActionButton(
                                icon: Icons.menu_book_outlined,
                                label: copy.viewDiseaseInfo,
                                showTrailingArrow: true,
                                height: isCompact ? 48 : 50,
                                onPressed: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (_) => DiseaseInfoPage(
                                        disease: prediction.disease,
                                        imagePath: widget.image.path,
                                        initialLanguage: _selectedLanguage,
                                      ),
                                    ),
                                  );
                                },
                              ),
                              const SizedBox(height: 11),

                              // Button 2: Prediction History.
                              _ResultActionButton(
                                icon: Icons.history_rounded,
                                label: copy.predictionHistory,
                                showTrailingArrow: true,
                                height: isCompact ? 48 : 50,
                                onPressed: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (_) => PredictionHistoryPage(
                                        initialLanguage: _selectedLanguage,
                                      ),
                                    ),
                                  );
                                },
                              ),
                              const SizedBox(height: 11),

                              // Button 3: Identify Another Image.
                              _ResultActionButton(
                                icon: Icons.arrow_back_rounded,
                                label: copy.identifyAnotherImage,
                                showTrailingArrow: false,
                                height: isCompact ? 48 : 50,
                                onPressed: () => Navigator.pop(context),
                              ),
                            ],
                          ),
                        ),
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

class _DiseaseColorScheme {
  final Color background;
  final Color border;
  final Color iconBackground;
  final Color divider;
  final Color accent;
  final Color titleText;
  final Color subtitleText;
  final Color track;

  const _DiseaseColorScheme({
    required this.background,
    required this.border,
    required this.iconBackground,
    required this.divider,
    required this.accent,
    required this.titleText,
    required this.subtitleText,
    required this.track,
  });

  static const _deadHeart = _DiseaseColorScheme(
    background: Color(0xFFFDECEC),
    border: Color(0xFFE57373),
    iconBackground: Color(0xFFF9D6D6),
    divider: Color(0xFFEFAFAF),
    accent: Color(0xFFD32F2F),
    titleText: Color(0xFF9E1C1C),
    subtitleText: Color(0xFF6E3535),
    track: Color(0xFFEBD9D9),
  );

  static const _healthyRice = _DiseaseColorScheme(
    background: Color(0xFFE5F5E7),
    border: Color(0xFF66BB6A),
    iconBackground: Color(0xFFCFEFD2),
    divider: Color(0xFFB5DFB8),
    accent: Color(0xFF158A29),
    titleText: Color(0xFF0A4D18),
    subtitleText: Color(0xFF3E6346),
    track: Color(0xFFD9E6DB),
  );

  static const _neckBlast = _DiseaseColorScheme(
    background: Color(0xFFF3EAE1),
    border: Color(0xFFA1887F),
    iconBackground: Color(0xFFE8D8C8),
    divider: Color(0xFFD1BCAE),
    accent: Color(0xFF6D4C30),
    titleText: Color(0xFF4E3019),
    subtitleText: Color(0xFF634C3A),
    track: Color(0xFFE3D9CF),
  );

  static const _whiteHead = _DiseaseColorScheme(
    background: Color(0xFFFFF6D6),
    border: Color(0xFFF0C954),
    iconBackground: Color(0xFFFFECB0),
    divider: Color(0xFFE6CF85),
    accent: Color(0xFFD8A000),
    titleText: Color(0xFF6B4200),
    subtitleText: Color(0xFF5C4B24),
    track: Color(0xFFEAE3CE),
  );

  static _DiseaseColorScheme forDisease(String rawDisease) {
    switch (rawDisease.trim().toLowerCase()) {
      case 'dead heart':
        return _deadHeart;
      case 'healthy rice':
        return _healthyRice;
      case 'neck blast':
        return _neckBlast;
      case 'white head':
        return _whiteHead;
      default:
        return _healthyRice;
    }
  }
}

class _ProbabilityBarRow extends StatelessWidget {
  final String rawDisease;
  final String label;
  final double probability;

  const _ProbabilityBarRow({
    required this.rawDisease,
    required this.label,
    required this.probability,
  });

  @override
  Widget build(BuildContext context) {
    final clamped = probability.clamp(0.0, 1.0);
    final percentText = '${(clamped * 100).toStringAsFixed(1)}%';
    final colors = _DiseaseColorScheme.forDisease(rawDisease);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        color: colors.background,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 13.8,
                    fontWeight: FontWeight.w700,
                    color: colors.titleText,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Text(
                percentText,
                textAlign: TextAlign.right,
                style: TextStyle(
                  fontSize: 13.8,
                  fontWeight: FontWeight.w700,
                  color: colors.titleText,
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          ClipRRect(
            borderRadius: BorderRadius.circular(99),
            child: SizedBox(
              height: 8,
              child: LinearProgressIndicator(
                value: clamped,
                color: colors.accent,
                backgroundColor: colors.track,
                borderRadius: BorderRadius.circular(99),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ResultActionButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool showTrailingArrow;
  final double height;
  final VoidCallback onPressed;

  const _ResultActionButton({
    required this.icon,
    required this.label,
    required this.showTrailingArrow,
    required this.height,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: height,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(height / 2),
        boxShadow: [
          BoxShadow(
            color: AppTheme.darkGreen.withValues(alpha: 0.045),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Material(
        color: Colors.white,
        shape: StadiumBorder(
          side: const BorderSide(color: Color(0xFF166F26), width: 1.45),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onPressed,
          splashColor: AppTheme.lightGreen,
          highlightColor: AppTheme.softGreenTint,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18),
            child: Row(
              children: [
                const SizedBox(width: 22),
                Expanded(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(icon, size: 22, color: const Color(0xFF0E6821)),
                      const SizedBox(width: 10),
                      Flexible(
                        child: Text(
                          label,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w700,
                            color: Color(0xFF0E4D1B),
                            letterSpacing: -0.1,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  width: 22,
                  child: showTrailingArrow
                      ? const Icon(
                          Icons.arrow_forward_rounded,
                          size: 20,
                          color: Color(0xFF0E6821),
                        )
                      : null,
                ),
              ],
            ),
          ),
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
  final _ResultCopy copy;
  final VoidCallback onRetry;

  const _SaveStatus({
    required this.isUploading,
    required this.imageUploaded,
    required this.isSaved,
    required this.error,
    required this.copy,
    required this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    if (isUploading) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(
                Icons.cloud_upload_outlined,
                color: AppTheme.primaryGreen,
                size: 20,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  imageUploaded ? copy.savingPrediction : copy.uploadingImage,
                  style: const TextStyle(
                    fontSize: 13.5,
                    fontWeight: FontWeight.w500,
                    color: AppTheme.textPrimary,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          ClipRRect(
            borderRadius: BorderRadius.circular(99),
            child: const LinearProgressIndicator(
              minHeight: 5,
              color: AppTheme.primaryGreen,
              backgroundColor: AppTheme.lightGreen,
            ),
          ),
        ],
      );
    }

    if (isSaved) {
      return Row(
        children: [
          const Icon(
            Icons.cloud_done_rounded,
            color: Color(0xFF148228),
            size: 22,
          ),
          const SizedBox(width: 9),
          Expanded(
            child: Text(
              copy.savedSuccess,
              style: const TextStyle(
                fontSize: 13.5,
                fontWeight: FontWeight.w500,
                color: Color(0xFF1D3B23),
              ),
            ),
          ),
        ],
      );
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF4E3),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFFF3D5A5)),
      ),
      child: Row(
        children: [
          const Icon(
            Icons.cloud_off_rounded,
            color: Colors.deepOrange,
            size: 21,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              error == null
                  ? copy.readyToSave
                  : '${copy.saveFailedPrefix}: $error',
              style: const TextStyle(fontSize: 12.8, color: Color(0xFF4A3519)),
            ),
          ),
          const SizedBox(width: 6),
          TextButton(
            onPressed: onRetry,
            style: TextButton.styleFrom(
              foregroundColor: const Color(0xFFC25E00),
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              minimumSize: Size.zero,
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            ),
            child: Text(
              imageUploaded ? copy.retrySave : copy.retryUpload,
              style: const TextStyle(fontWeight: FontWeight.w700),
            ),
          ),
        ],
      ),
    );
  }
}

/// Subtle sweeping light-green curve across the top-right header area.
class _ResultHeaderCurvePainter extends CustomPainter {
  const _ResultHeaderCurvePainter();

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

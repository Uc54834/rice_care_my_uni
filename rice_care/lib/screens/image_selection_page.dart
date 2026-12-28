import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';

import '../services/prediction_service.dart';
import '../theme/app_theme.dart';
import '../widgets/app_language_selector.dart';
import '../widgets/login_decorations.dart';
import 'paddy_field_details_page.dart';
import 'prediction_history_page.dart';
import 'result_page.dart';

class _IdentificationCopy {
  final String appSubtitle;
  final String heading;
  final String description;
  final String uploadPlaceholder;
  final String captureImage;
  final String chooseFromGallery;
  final String predictDisease;
  final String predicting;
  final String loadingModel;
  final String retryModel;
  final String viewHistory;
  final String addPaddyField;
  final String historyTooltip;
  final String removeImageTooltip;
  final String unableToPreview;
  final String selectImageFirst;
  final String unsupportedImage;
  final String unreadableImage;
  final String predictionFailedPrefix;
  final String modelInitFailedPrefix;
  final String cameraDenied;
  final String galleryDenied;
  final String cameraOpenError;
  final String galleryOpenError;

  const _IdentificationCopy({
    required this.appSubtitle,
    required this.heading,
    required this.description,
    required this.uploadPlaceholder,
    required this.captureImage,
    required this.chooseFromGallery,
    required this.predictDisease,
    required this.predicting,
    required this.loadingModel,
    required this.retryModel,
    required this.viewHistory,
    required this.addPaddyField,
    required this.historyTooltip,
    required this.removeImageTooltip,
    required this.unableToPreview,
    required this.selectImageFirst,
    required this.unsupportedImage,
    required this.unreadableImage,
    required this.predictionFailedPrefix,
    required this.modelInitFailedPrefix,
    required this.cameraDenied,
    required this.galleryDenied,
    required this.cameraOpenError,
    required this.galleryOpenError,
  });

  static _IdentificationCopy forLanguage(AppLanguage language) {
    switch (language) {
      case AppLanguage.sinhala:
        return const _IdentificationCopy(
          appSubtitle: 'වී රෝග හඳුනාගැනීම',
          heading: 'වී රෝග හඳුනා ගන්න',
          description:
              'රෝග හඳුනා ගැනීමට වී ශාක ඡායාරූපයක් ගන්න හෝ උඩුගත කරන්න.',
          uploadPlaceholder: 'වී ශාක ඡායාරූපයක් තෝරන්න',
          captureImage: 'ඡායාරූපයක් ගන්න',
          chooseFromGallery: 'ගැලරියෙන් තෝරන්න',
          predictDisease: 'රෝගය හඳුනා ගන්න',
          predicting: 'හඳුනා ගනිමින්...',
          loadingModel: 'ආකෘතිය පූරණය වේ...',
          retryModel: 'ආකෘතිය නැවත පූරණය කරන්න',
          viewHistory: 'අනාවැකි ඉතිහාසය බලන්න',
          addPaddyField: 'තවත් කුඹුරු ඉඩමක් එක් කරන්න',
          historyTooltip: 'අනාවැකි ඉතිහාසය',
          removeImageTooltip: 'තෝරාගත් ඡායාරූපය ඉවත් කරන්න',
          unableToPreview: 'මෙම ඡායාරූපය පෙන්විය නොහැක',
          selectImageFirst: 'පළමුව වී ශාක ඡායාරූපයක් තෝරන්න හෝ ගන්න.',
          unsupportedImage:
              'මෙම ගොනුව සහාය දක්වන ඡායාරූපයක් නොවේ. වෙනත් ඡායාරූපයක් තෝරන්න.',
          unreadableImage:
              'තෝරාගත් ඡායාරූපය කියවිය නොහැක. වෙනත් ඡායාරූපයක් තෝරන්න.',
          predictionFailedPrefix: 'අනාවැකිය අසාර්ථක විය',
          modelInitFailedPrefix: 'ආකෘතිය ආරම්භ කිරීම අසාර්ථක විය',
          cameraDenied: 'කැමරාවට අවසර ප්‍රතික්ෂේප විය. සැකසීම් වලින් අවසර ලබා දී නැවත උත්සාහ කරන්න.',
          galleryDenied: 'ගැලරියට අවසර ප්‍රතික්ෂේප විය. සැකසීම් වලින් අවසර ලබා දී නැවත උත්සාහ කරන්න.',
          cameraOpenError: 'කැමරාව විවෘත කළ නොහැක. කරුණාකර නැවත උත්සාහ කරන්න.',
          galleryOpenError: 'ගැලරිය විවෘත කළ නොහැක. කරුණාකර නැවත උත්සාහ කරන්න.',
        );
      case AppLanguage.tamil:
        return const _IdentificationCopy(
          appSubtitle: 'நெல் நோய் கண்டறிதல்',
          heading: 'நெல் நோயைக் கண்டறியவும்',
          description: 'நோய்களைக் கண்டறிய நெல் பயிர் படத்தை எடுக்கவும் அல்லது பதிவேற்றவும்.',
          uploadPlaceholder: 'நெல் பயிர் படத்தைத் தேர்ந்தெடுக்கவும்',
          captureImage: 'படம் எடுக்கவும்',
          chooseFromGallery: 'கேலரியிலிருந்து தேர்வு',
          predictDisease: 'நோயைக் கண்டறியவும்',
          predicting: 'கண்டறிகிறது...',
          loadingModel: 'மாதிரி ஏற்றப்படுகிறது...',
          retryModel: 'மாதிரியை மீண்டும் தொடங்கவும்',
          viewHistory: 'கணிப்பு வரலாற்றைப் பார்க்கவும்',
          addPaddyField: 'மற்றொரு நெல் வயலைச் சேர்க்கவும்',
          historyTooltip: 'கணிப்பு வரலாறு',
          removeImageTooltip: 'தேர்ந்தெடுத்த படத்தை அகற்று',
          unableToPreview: 'இந்தப் படத்தைக் காண்பிக்க முடியவில்லை',
          selectImageFirst: 'முதலில் நெல் பயிர் படத்தைத் தேர்ந்தெடுக்கவும் அல்லது எடுக்கவும்.',
          unsupportedImage: 'இந்தக் கோப்பு ஆதரிக்கப்படும் படம் அல்ல. வேறு படத்தைத் தேர்ந்தெடுக்கவும்.',
          unreadableImage: 'தேர்ந்தெடுத்த படத்தைப் படிக்க முடியவில்லை. வேறு படத்தைத் தேர்ந்தெடுக்கவும்.',
          predictionFailedPrefix: 'கணிப்பு தோல்வியடைந்தது',
          modelInitFailedPrefix: 'மாதிரி தொடக்கம் தோல்வியடைந்தது',
          cameraDenied: 'கேமரா அனுமதி மறுக்கப்பட்டது. அமைப்புகளில் இயக்கி மீண்டும் முயற்சிக்கவும்.',
          galleryDenied: 'கேலரி அனுமதி மறுக்கப்பட்டது. அமைப்புகளில் இயக்கி மீண்டும் முயற்சிக்கவும்.',
          cameraOpenError:
              'கேமராவைத் திறக்க முடியவில்லை. மீண்டும் முயற்சிக்கவும்.',
          galleryOpenError:
              'கேலரியைத் திறக்க முடியவில்லை. மீண்டும் முயற்சிக்கவும்.',
        );
      case AppLanguage.english:
        return const _IdentificationCopy(
          appSubtitle: 'Rice Disease Detection',
          heading: 'Identify Rice Disease',
          description:
              'Capture or upload a rice plant image to identify diseases.',
          uploadPlaceholder: 'Select Rice Plant Image',
          captureImage: 'Capture Image',
          chooseFromGallery: 'Choose from Gallery',
          predictDisease: 'Predict Disease',
          predicting: 'Predicting...',
          loadingModel: 'Loading model...',
          retryModel: 'Retry Model Initialization',
          viewHistory: 'View Prediction History',
          addPaddyField: 'Add Another Paddy Field',
          historyTooltip: 'Prediction history',
          removeImageTooltip: 'Remove selected image',
          unableToPreview: 'Unable to preview this image',
          selectImageFirst: 'Select or capture a rice plant image first.',
          unsupportedImage: 'This file is not a supported or readable image. Please choose another image.',
          unreadableImage: 'The selected image could not be read. Please choose another image.',
          predictionFailedPrefix: 'Prediction failed',
          modelInitFailedPrefix: 'Model initialization failed',
          cameraDenied: 'Permission to use the camera was denied. Enable it in your device settings and try again.',
          galleryDenied: 'Permission to use the photo library was denied. Enable it in your device settings and try again.',
          cameraOpenError: 'Unable to open the camera. Please try again.',
          galleryOpenError:
              'Unable to open the photo library. Please try again.',
        );
    }
  }
}

class IdentificationPage extends StatefulWidget {
  const IdentificationPage({super.key});

  @override
  State<IdentificationPage> createState() => _IdentificationPageState();
}

class _IdentificationPageState extends State<IdentificationPage> {
  final ImagePicker _imagePicker = ImagePicker();
  final PredictionService _predictionService = PredictionService();

  AppLanguage _selectedLanguage = AppLanguage.english;
  XFile? _selectedImage;
  bool _isPickingImage = false;
  bool _isInitializingModel = true;
  bool _isPredicting = false;
  String? _modelError;

  _IdentificationCopy get _copy =>
      _IdentificationCopy.forLanguage(_selectedLanguage);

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

  void _onLanguageSelected(AppLanguage language) {
    if (_selectedLanguage == language) return;
    setState(() => _selectedLanguage = language);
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
        _showMessage(_copy.unsupportedImage);
        return;
      }

      setState(() => _selectedImage = image);
    } on PlatformException catch (error) {
      _showPickerError(source, error);
    } on FileSystemException {
      _showMessage(_copy.unreadableImage);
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
    final code = error.code.toLowerCase();
    final isDenied = code.contains('access_denied');
    final message = source == ImageSource.camera
        ? (isDenied ? _copy.cameraDenied : _copy.cameraOpenError)
        : (isDenied ? _copy.galleryDenied : _copy.galleryOpenError);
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
      _showMessage(_copy.selectImageFirst);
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
          builder: (_) => ResultPage(
            prediction: prediction,
            image: image,
            initialLanguage: _selectedLanguage,
          ),
        ),
      );
    } catch (error) {
      _showMessage('${_copy.predictionFailedPrefix}: $error');
    } finally {
      if (mounted) setState(() => _isPredicting = false);
    }
  }

  void _openHistory() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) =>
            PredictionHistoryPage(initialLanguage: _selectedLanguage),
      ),
    );
  }

  void _openAddPaddyField() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const PaddyFieldDetailsPage(isAddingField: true),
      ),
    );
  }

  Widget _buildHeader(double topInset, _IdentificationCopy copy) {
    return SizedBox(
      width: double.infinity,
      child: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(
              'assets/images/decorations/identification_paddy_banner.png',
              fit: BoxFit.cover,
              alignment: Alignment.topRight,
              filterQuality: FilterQuality.high,
            ),
          ),
          // Soft bottom fade blending the white wave area into the page canvas.
          const Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            height: 16,
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Color(0x00F6FBF6), Color(0xFFF6FBF6)],
                ),
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.fromLTRB(16, topInset + 10, 12, 48),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      SizedBox(
                        width: 40,
                        height: 40,
                        child: MultiplyBlend(
                          child: Image.asset(
                            'assets/images/ricecare_logo.png',
                            fit: BoxFit.contain,
                            filterQuality: FilterQuality.high,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Text(
                              'RiceCare',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.w900,
                                fontStyle: FontStyle.italic,
                                color: AppTheme.darkGreen,
                                letterSpacing: -0.5,
                                height: 1.05,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              copy.appSubtitle,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontSize: 12.5,
                                fontWeight: FontWeight.w600,
                                color: Color(0xFF3E6346),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 6),
                ConstrainedBox(
                  constraints: BoxConstraints(
                    maxWidth: (MediaQuery.sizeOf(context).width * 0.54).clamp(
                      150.0,
                      220.0,
                    ),
                  ),
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    alignment: Alignment.centerRight,
                    child: AppLanguageSelector(
                      selectedLanguage: _selectedLanguage,
                      onSelected: _onLanguageSelected,
                      useFullLabels: true,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildUploadCard(_IdentificationCopy copy, double cardHeight) {
    final isEmpty = _selectedImage == null;
    final canPick = !_isPickingImage && !_isPredicting;

    return GestureDetector(
      onTap: isEmpty && canPick ? () => _pickImage(ImageSource.gallery) : null,
      child: CustomPaint(
        foregroundPainter: isEmpty ? const _DashedBorderPainter() : null,
        child: Container(
          height: cardHeight,
          width: double.infinity,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(22),
            gradient: const LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Color(0xFFF3FCF3), Color(0xFFE5F6E5)],
            ),
            border: isEmpty
                ? null
                : Border.all(color: const Color(0xFF9CD4A2), width: 1.6),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(21),
            child: isEmpty
                ? Stack(
                    fit: StackFit.expand,
                    children: [
                      // Bottom-left light-green rice leaves decoration.
                      Positioned(
                        left: -4,
                        bottom: -4,
                        width: 108,
                        height: 99,
                        child: IgnorePointer(
                          child: Opacity(
                            opacity: 0.9,
                            child: Image.asset(
                              'assets/images/decorations/rice_upload_decoration.png',
                              fit: BoxFit.contain,
                              alignment: Alignment.bottomLeft,
                              filterQuality: FilterQuality.high,
                            ),
                          ),
                        ),
                      ),
                      // Bottom-right mirrored light-green rice leaves decoration.
                      Positioned(
                        right: -4,
                        bottom: -4,
                        width: 108,
                        height: 99,
                        child: IgnorePointer(
                          child: Opacity(
                            opacity: 0.9,
                            child: Transform.flip(
                              flipX: true,
                              child: Image.asset(
                                'assets/images/decorations/rice_upload_decoration.png',
                                fit: BoxFit.contain,
                                alignment: Alignment.bottomLeft,
                                filterQuality: FilterQuality.high,
                              ),
                            ),
                          ),
                        ),
                      ),
                      // Centered gallery-add icon and placeholder text.
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 24),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Icon(
                              Icons.add_photo_alternate_outlined,
                              size: 62,
                              color: Color(0xFF1E842E),
                            ),
                            const SizedBox(height: 10),
                            Text(
                              copy.uploadPlaceholder,
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w700,
                                color: Color(0xFF165F26),
                              ),
                            ),
                          ],
                        ),
                      ),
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
                            Center(child: Text(copy.unableToPreview)),
                      ),
                      Positioned(
                        top: 8,
                        right: 8,
                        child: Material(
                          color: Colors.white.withValues(alpha: 0.92),
                          shape: const CircleBorder(),
                          child: IconButton(
                            tooltip: copy.removeImageTooltip,
                            onPressed: _isPredicting
                                ? null
                                : _removeSelectedImage,
                            icon: const Icon(
                              Icons.close,
                              color: AppTheme.primaryGreen,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
          ),
        ),
      ),
    );
  }

  Widget _buildPillOutlinedButton({
    required Widget icon,
    required String label,
    required VoidCallback? onPressed,
    double height = 50,
    double fontSize = 15,
    bool emphasizeBorder = false,
  }) {
    final isDisabled = onPressed == null;
    final borderColor = isDisabled
        ? const Color(0xFFBCD4C0)
        : emphasizeBorder
        ? const Color(0xFF1A7F2E)
        : const Color(0xFF3E944D);
    final textColor = isDisabled ? const Color(0xFF6B8570) : AppTheme.darkGreen;

    return SizedBox(
      height: height,
      child: OutlinedButton(
        onPressed: onPressed,
        style: OutlinedButton.styleFrom(
          backgroundColor: Colors.white,
          disabledBackgroundColor: Colors.white.withValues(alpha: 0.78),
          foregroundColor: AppTheme.darkGreen,
          disabledForegroundColor: const Color(0xFF6B8570),
          side: BorderSide(
            color: borderColor,
            width: emphasizeBorder ? 1.5 : 1.25,
          ),
          shape: const StadiumBorder(),
          elevation: 0,
          padding: const EdgeInsets.symmetric(horizontal: 14),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            icon,
            const SizedBox(width: 8),
            Flexible(
              child: Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: fontSize,
                  fontWeight: FontWeight.w700,
                  color: textColor,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBottomWave(double bottomInset) {
    return Container(
      width: double.infinity,
      color: const Color(0xFF127024),
      child: Padding(
        padding: EdgeInsets.only(bottom: bottomInset > 0 ? bottomInset : 0),
        child: AspectRatio(
          aspectRatio: 3 / 1,
          child: Stack(
            fit: StackFit.expand,
            children: [
              Image.asset(
                'assets/images/decorations/farmer_bottom_wave.png',
                width: double.infinity,
                fit: BoxFit.cover,
                alignment: Alignment.bottomCenter,
                filterQuality: FilterQuality.high,
              ),
              const Positioned(
                top: 0,
                left: 0,
                right: 0,
                height: 20,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [Color(0xFFF6FBF6), Color(0x00F6FBF6)],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final copy = _copy;
    final mediaPadding = MediaQuery.paddingOf(context);
    final viewInsetsBottom = MediaQuery.viewInsetsOf(context).bottom;
    final screenWidth = MediaQuery.sizeOf(context).width;
    final isCompact = screenWidth < 380;
    final scanSize = isCompact ? 104.0 : 120.0;
    final uploadHeight = isCompact ? 182.0 : 206.0;
    final canPick = !_isPickingImage && !_isPredicting;

    final Widget predictIcon = _isPredicting || _isInitializingModel
        ? const SizedBox(
            width: 19,
            height: 19,
            child: CircularProgressIndicator(
              strokeWidth: 2.2,
              color: Color(0xFF1E842E),
            ),
          )
        : const Icon(
            Icons.center_focus_weak_rounded,
            size: 22,
            color: Color(0xFF1E842E),
          );

    final String predictLabel = _isPredicting
        ? copy.predicting
        : _isInitializingModel
        ? copy.loadingModel
        : copy.predictDisease;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark.copyWith(
        statusBarColor: Colors.transparent,
        systemNavigationBarColor: const Color(0xFF127024),
        systemNavigationBarIconBrightness: Brightness.light,
      ),
      child: Scaffold(
        backgroundColor: const Color(0xFFF6FBF6),
        body: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: constraints.maxHeight),
                child: IntrinsicHeight(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      _buildHeader(mediaPadding.top, copy),
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.fromLTRB(20, 0, 20, 12),
                          child: Center(
                            child: ConstrainedBox(
                              constraints: const BoxConstraints(maxWidth: 480),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  // Center rice disease scan illustration.
                                  Center(
                                    child: SizedBox(
                                      width: scanSize,
                                      height: scanSize,
                                      child: Image.asset(
                                        'assets/images/illustrations/rice_disease_scan.png',
                                        fit: BoxFit.contain,
                                        filterQuality: FilterQuality.high,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 8),

                                  // Heading + subtle tapered lime-green accent.
                                  Text(
                                    copy.heading,
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      fontSize: isCompact ? 23 : 26,
                                      fontWeight: FontWeight.w900,
                                      color: AppTheme.darkGreen,
                                      letterSpacing: -0.4,
                                      height: 1.15,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Center(
                                    child: CustomPaint(
                                      size: const Size(124, 6),
                                      painter: const _HeadingAccentPainter(),
                                    ),
                                  ),
                                  const SizedBox(height: 8),

                                  // Description.
                                  Text(
                                    copy.description,
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      fontSize: isCompact ? 13.5 : 14.5,
                                      color: AppTheme.textSecondary,
                                      height: 1.35,
                                    ),
                                  ),
                                  const SizedBox(height: 18),

                                  // Image upload card with corner rice decorations.
                                  _buildUploadCard(copy, uploadHeight),
                                  const SizedBox(height: 18),

                                  // Side-by-side Capture & Gallery buttons.
                                  Row(
                                    children: [
                                      Expanded(
                                        child: _buildPillOutlinedButton(
                                          icon: const Icon(
                                            Icons.camera_alt_outlined,
                                            size: 20,
                                            color: Color(0xFF1E842E),
                                          ),
                                          label: copy.captureImage,
                                          fontSize: isCompact ? 13 : 14,
                                          onPressed: canPick
                                              ? () => _pickImage(
                                                  ImageSource.camera,
                                                )
                                              : null,
                                        ),
                                      ),
                                      const SizedBox(width: 10),
                                      Expanded(
                                        child: _buildPillOutlinedButton(
                                          icon: const Icon(
                                            Icons.photo_library_outlined,
                                            size: 20,
                                            color: Color(0xFF1E842E),
                                          ),
                                          label: copy.chooseFromGallery,
                                          fontSize: isCompact ? 13 : 14,
                                          onPressed: canPick
                                              ? () => _pickImage(
                                                  ImageSource.gallery,
                                                )
                                              : null,
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 12),

                                  // Predict Disease (or Retry Model Initialization on error).
                                  if (_modelError == null)
                                    _buildPillOutlinedButton(
                                      icon: predictIcon,
                                      label: predictLabel,
                                      height: 52,
                                      fontSize: 15.5,
                                      emphasizeBorder: true,
                                      onPressed:
                                          _selectedImage == null ||
                                              _isPredicting ||
                                              _isInitializingModel
                                          ? null
                                          : _predictSelectedImage,
                                    )
                                  else ...[
                                    _buildPillOutlinedButton(
                                      icon: const Icon(
                                        Icons.refresh_rounded,
                                        size: 22,
                                        color: Color(0xFF1E842E),
                                      ),
                                      label: copy.retryModel,
                                      height: 52,
                                      fontSize: 15,
                                      emphasizeBorder: true,
                                      onPressed: _isPredicting
                                          ? null
                                          : _initializeModel,
                                    ),
                                    const SizedBox(height: 8),
                                    Text(
                                      '${copy.modelInitFailedPrefix}: $_modelError',
                                      style: const TextStyle(
                                        color: AppTheme.errorRed,
                                        fontSize: 12.5,
                                      ),
                                      textAlign: TextAlign.center,
                                    ),
                                  ],
                                  const SizedBox(height: 12),

                                  // View Prediction History button.
                                  _buildPillOutlinedButton(
                                    icon: const Icon(
                                      Icons.history_rounded,
                                      size: 22,
                                      color: Color(0xFF1E842E),
                                    ),
                                    label: copy.viewHistory,
                                    height: 50,
                                    fontSize: 15,
                                    onPressed: _openHistory,
                                  ),
                                  const SizedBox(height: 12),

                                  // Add Another Paddy Field button.
                                  _buildPillOutlinedButton(
                                    icon: const Icon(
                                      Icons.add_rounded,
                                      size: 24,
                                      color: Color(0xFF1E842E),
                                    ),
                                    label: copy.addPaddyField,
                                    height: 50,
                                    fontSize: 15,
                                    onPressed: _openAddPaddyField,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                      _buildBottomWave(
                        viewInsetsBottom > 0 ? 0 : mediaPadding.bottom,
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

/// Soft tapered lime-green brushstroke beneath the main heading.
class _HeadingAccentPainter extends CustomPainter {
  const _HeadingAccentPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final path = Path()
      ..moveTo(0, h * 0.72)
      ..quadraticBezierTo(w * 0.45, h * 0.05, w, h * 0.35)
      ..quadraticBezierTo(w * 0.48, h * 0.72, 0, h * 0.95)
      ..close();
    final paint = Paint()
      ..color = const Color(0xFF83CE58).withValues(alpha: 0.72);
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

/// Clean rounded dashed green border around the empty image upload card.
class _DashedBorderPainter extends CustomPainter {
  const _DashedBorderPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final rect = RRect.fromRectAndRadius(
      Offset.zero & size,
      const Radius.circular(22),
    );
    final path = Path()..addRRect(rect);
    final paint = Paint()
      ..color = const Color(0xFF60B262)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.6;

    const dashWidth = 7.0;
    const dashSpace = 5.0;

    for (final metric in path.computeMetrics()) {
      double distance = 0;
      while (distance < metric.length) {
        final next = (distance + dashWidth).clamp(0.0, metric.length);
        canvas.drawPath(metric.extractPath(distance, next), paint);
        distance += dashWidth + dashSpace;
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

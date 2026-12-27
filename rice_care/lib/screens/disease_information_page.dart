import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../data/disease_data.dart';
import '../theme/app_theme.dart';
import '../widgets/app_language_selector.dart';
import '../widgets/login_decorations.dart';

class DiseaseInfoPage extends StatefulWidget {
  final String disease;
  final String? imagePath;
  final AppLanguage initialLanguage;

  const DiseaseInfoPage({
    super.key,
    required this.disease,
    this.imagePath,
    this.initialLanguage = AppLanguage.english,
  });

  @override
  State<DiseaseInfoPage> createState() => _DiseaseInfoPageState();
}

class _DiseaseInfoPageState extends State<DiseaseInfoPage> {
  late AppLanguage _selectedLanguage;

  @override
  void initState() {
    super.initState();
    _selectedLanguage = widget.initialLanguage;
  }

  void _onLanguageSelected(AppLanguage language) {
    if (_selectedLanguage == language) return;
    setState(() => _selectedLanguage = language);
  }

  Widget _buildHeader(double topInset, DiseasePageCopy copy, bool isCompact) {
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
          SizedBox(height: isCompact ? 4 : 6),

          // Title row + existing English / Sinhala / Tamil language selector.
          Padding(
            padding: const EdgeInsets.only(left: 12),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(
                  child: Text(
                    copy.pageTitle,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: isCompact ? 20 : 23,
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

  Widget _buildDiseaseImage(DiseaseInfoContent info, double imageHeight) {
    final path = widget.imagePath?.trim();
    Widget fallbackContent() {
      if (info.isHealthy) {
        return Stack(
          fit: StackFit.expand,
          children: [
            Image.asset(
              'assets/images/rice_field_bg.png',
              fit: BoxFit.cover,
              alignment: const Alignment(0, 0.72),
              filterQuality: FilterQuality.high,
            ),
            const DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Color(0x110B4D18), Color(0x400B4D18)],
                ),
              ),
            ),
          ],
        );
      }

      return Container(
        height: imageHeight,
        width: double.infinity,
        color: info.fallbackBackground,
        child: Stack(
          fit: StackFit.expand,
          children: [
            Positioned(
              right: -18,
              bottom: -18,
              child: Icon(
                info.fallbackIcon,
                size: 132,
                color: AppTheme.primaryGreen.withValues(alpha: 0.12),
              ),
            ),
            Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 62,
                    height: 62,
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.9),
                      shape: BoxShape.circle,
                      border: Border.all(color: AppTheme.borderGreen),
                    ),
                    child: Icon(
                      info.fallbackIcon,
                      size: 32,
                      color: AppTheme.primaryGreen,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    info.displayName,
                    textAlign: TextAlign.center,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 14.5,
                      fontWeight: FontWeight.w700,
                      color: AppTheme.darkGreen,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      );
    }

    return Container(
      height: imageHeight,
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0xFFDBEADF)),
        boxShadow: [
          BoxShadow(
            color: AppTheme.darkGreen.withValues(alpha: 0.09),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(17),
        child: path != null && path.isNotEmpty
            ? Image.file(
                File(path),
                height: imageHeight,
                width: double.infinity,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => fallbackContent(),
              )
            : fallbackContent(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final copy = DiseasePageCopy.forLanguage(_selectedLanguage);
    final info = DiseaseData.getInfo(widget.disease, _selectedLanguage);
    final mediaPadding = MediaQuery.paddingOf(context);
    final screenWidth = MediaQuery.sizeOf(context).width;
    final isCompact = screenWidth < 360;
    final horizontalPad = isCompact ? 16.0 : 18.0;
    final imageHeight = isCompact ? 148.0 : 168.0;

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
              colors: [Color(0xFFF9FCF9), Color(0xFFF3FAF3), Color(0xFFEAF4EC)],
            ),
          ),
          child: Stack(
            children: [
              // Subtle soft-green decorative curve across top-right corner.
              const Positioned(
                top: 0,
                left: 0,
                right: 0,
                height: 170,
                child: IgnorePointer(
                  child: CustomPaint(painter: _DiseaseHeaderCurvePainter()),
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
                        2,
                        horizontalPad,
                        22,
                      ),
                      child: Center(
                        child: ConstrainedBox(
                          constraints: const BoxConstraints(maxWidth: 540),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              // Disease-specific rice plant image.
                              _buildDiseaseImage(info, imageHeight),
                              const SizedBox(height: 12),

                              // Prominent disease name.
                              Text(
                                info.displayName,
                                style: TextStyle(
                                  fontSize: isCompact ? 21 : 24,
                                  fontWeight: FontWeight.w900,
                                  color: const Color(0xFF0B4D18),
                                  letterSpacing: -0.35,
                                  height: 1.2,
                                ),
                              ),
                              const SizedBox(height: 12),

                              // A. Disease Description.
                              _IconSectionCard(
                                icon: Icons.info_outline_rounded,
                                title: copy.descriptionTitle,
                                isCompact: isCompact,
                                body: Text(
                                  info.description,
                                  style: const TextStyle(
                                    fontSize: 13.8,
                                    color: Color(0xFF2B3F2F),
                                    height: 1.42,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 11),

                              // B. Symptoms (or Healthy Crop Signs).
                              _IconSectionCard(
                                icon: info.isHealthy
                                    ? Icons.check_circle_outline_rounded
                                    : Icons.warning_amber_rounded,
                                title: info.symptomsTitle,
                                isCompact: isCompact,
                                body: _BulletList(items: info.symptoms),
                              ),
                              const SizedBox(height: 11),

                              // C. Causes (or Factors Supporting Crop Health).
                              _IconSectionCard(
                                icon: Icons.biotech_outlined,
                                title: info.causesTitle,
                                isCompact: isCompact,
                                body: Text(
                                  info.causes,
                                  style: const TextStyle(
                                    fontSize: 13.8,
                                    color: Color(0xFF2B3F2F),
                                    height: 1.42,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 11),

                              // D. Treatment and Management.
                              _TreatmentCard(
                                info: info,
                                copy: copy,
                                isCompact: isCompact,
                              ),
                              const SizedBox(height: 11),

                              // E. Prevention.
                              _IconSectionCard(
                                icon: Icons.shield_outlined,
                                title: info.preventionTitle,
                                isCompact: isCompact,
                                body: _BulletList(items: info.prevention),
                              ),
                              const SizedBox(height: 18),

                              // Back to Results pill outlined button.
                              _BackToResultsButton(
                                label: copy.backToResults,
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

class _CardShell extends StatelessWidget {
  final Widget child;
  final bool isCompact;

  const _CardShell({required this.child, required this.isCompact});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: isCompact ? 12 : 14,
        vertical: isCompact ? 12 : 13,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE3EEE5)),
        boxShadow: [
          BoxShadow(
            color: AppTheme.darkGreen.withValues(alpha: 0.055),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: child,
    );
  }
}

class _IconBadge extends StatelessWidget {
  final IconData icon;

  const _IconBadge({required this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 42,
      height: 42,
      decoration: const BoxDecoration(
        color: Color(0xFFE0F3E2),
        shape: BoxShape.circle,
      ),
      child: Icon(icon, color: const Color(0xFF117A24), size: 23),
    );
  }
}

class _IconSectionCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final Widget body;
  final bool isCompact;

  const _IconSectionCard({
    required this.icon,
    required this.title,
    required this.body,
    required this.isCompact,
  });

  @override
  Widget build(BuildContext context) {
    return _CardShell(
      isCompact: isCompact,
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Align(
              alignment: Alignment.topCenter,
              child: Padding(
                padding: const EdgeInsets.only(top: 2),
                child: _IconBadge(icon: icon),
              ),
            ),
            Container(
              width: 1,
              margin: EdgeInsets.symmetric(horizontal: isCompact ? 10 : 12),
              color: const Color(0xFFD9E8DC),
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: isCompact ? 15.5 : 16.5,
                      fontWeight: FontWeight.w800,
                      color: const Color(0xFF0E4D1B),
                      letterSpacing: -0.2,
                    ),
                  ),
                  const SizedBox(height: 5),
                  body,
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _BulletList extends StatelessWidget {
  final List<String> items;

  const _BulletList({required this.items});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (var i = 0; i < items.length; i++) ...[
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 6,
                height: 6,
                margin: const EdgeInsets.only(top: 7, right: 9),
                decoration: const BoxDecoration(
                  color: Color(0xFF147E27),
                  shape: BoxShape.circle,
                ),
              ),
              Expanded(
                child: Text(
                  items[i],
                  style: const TextStyle(
                    fontSize: 13.7,
                    color: Color(0xFF2B3F2F),
                    height: 1.4,
                  ),
                ),
              ),
            ],
          ),
          if (i < items.length - 1) const SizedBox(height: 5),
        ],
      ],
    );
  }
}

class _TreatmentCard extends StatelessWidget {
  final DiseaseInfoContent info;
  final DiseasePageCopy copy;
  final bool isCompact;

  const _TreatmentCard({
    required this.info,
    required this.copy,
    required this.isCompact,
  });

  @override
  Widget build(BuildContext context) {
    return _CardShell(
      isCompact: isCompact,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Align(
                  alignment: Alignment.topCenter,
                  child: _IconBadge(
                    icon: info.isHealthy
                        ? Icons.spa_outlined
                        : Icons.healing_outlined,
                  ),
                ),
                Container(
                  width: 1,
                  margin: EdgeInsets.symmetric(horizontal: isCompact ? 10 : 12),
                  color: const Color(0xFFD9E8DC),
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        info.treatmentTitle,
                        style: TextStyle(
                          fontSize: isCompact ? 15.5 : 16.5,
                          fontWeight: FontWeight.w800,
                          color: const Color(0xFF0E4D1B),
                          letterSpacing: -0.2,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFFD8F0DA),
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: Text(
                          info.hasChemicalControl
                              ? copy.chemicalControlBadge
                              : copy.healthyBadge,
                          style: const TextStyle(
                            fontSize: 12.5,
                            fontWeight: FontWeight.w700,
                            color: Color(0xFF0E4D1B),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),

          if (info.hasChemicalControl) ...[
            for (var i = 0; i < info.chemicalOptions.length; i++) ...[
              _ChemicalOptionRow(name: info.chemicalOptions[i]),
              if (i < info.chemicalOptions.length - 1)
                const SizedBox(height: 8),
            ],
            if (info.safetyWarning != null) ...[
              const SizedBox(height: 12),
              _SafetyWarningBox(message: info.safetyWarning!),
            ],
          ] else ...[
            Padding(
              padding: const EdgeInsets.only(left: 4),
              child: _BulletList(items: info.managementNotes),
            ),
          ],
        ],
      ),
    );
  }
}

class _ChemicalOptionRow extends StatelessWidget {
  final String name;

  const _ChemicalOptionRow({required this.name});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFFC5DAC8), width: 1.1),
      ),
      clipBehavior: Clip.antiAlias,
      child: IntrinsicHeight(
        child: Row(
          children: [
            Container(
              width: 48,
              color: const Color(0xFFE3F5E4),
              padding: const EdgeInsets.symmetric(vertical: 9),
              child: const Center(
                child: Icon(
                  Icons.eco_outlined,
                  color: Color(0xFF148228),
                  size: 20,
                ),
              ),
            ),
            Container(width: 1, color: const Color(0xFFCFE4D1)),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 9,
                ),
                child: Text(
                  name,
                  style: const TextStyle(
                    fontSize: 13.8,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF1A311F),
                    height: 1.25,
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

class _SafetyWarningBox extends StatelessWidget {
  final String message;

  const _SafetyWarningBox({required this.message});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF8E1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFF3DFA2)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.only(top: 1),
            child: Icon(
              Icons.warning_amber_rounded,
              color: Color(0xFFD99B00),
              size: 21,
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              message,
              style: const TextStyle(
                fontSize: 12.6,
                color: Color(0xFF473A18),
                height: 1.4,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _BackToResultsButton extends StatelessWidget {
  final String label;
  final double height;
  final VoidCallback onPressed;

  const _BackToResultsButton({
    required this.label,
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
        shape: const StadiumBorder(
          side: BorderSide(color: Color(0xFF166F26), width: 1.45),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onPressed,
          splashColor: AppTheme.lightGreen,
          highlightColor: AppTheme.softGreenTint,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(
                  Icons.arrow_back_rounded,
                  size: 22,
                  color: Color(0xFF0E6821),
                ),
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
}

/// Subtle sweeping light-green curve across the top-right header area.
class _DiseaseHeaderCurvePainter extends CustomPainter {
  const _DiseaseHeaderCurvePainter();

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

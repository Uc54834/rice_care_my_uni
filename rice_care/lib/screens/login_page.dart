import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../services/auth_service.dart';
import '../theme/app_theme.dart';
import '../widgets/login_decorations.dart';
import 'farmer_details_page.dart';
import 'image_selection_page.dart';
import 'paddy_field_details_page.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final AuthService _authService = AuthService();

  bool isLoading = false;

  Future<void> _checkFarmerRegistrationAndNavigate() async {
    final hasDetails = await _authService.hasFarmerDetails();
    final hasFields = hasDetails ? await _authService.hasPaddyFields() : false;

    if (!mounted) return;

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => !hasDetails
            ? const FarmerDetailsPage()
            : hasFields
            ? const IdentificationPage()
            : const PaddyFieldDetailsPage(),
      ),
    );
  }

  Future<void> _handleGoogleSignIn() async {
    if (isLoading) return;
    setState(() => isLoading = true);

    try {
      await _authService.signInWithGoogle();
      await _checkFarmerRegistrationAndNavigate();
    } catch (error) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(_friendlyError(error, 'Google Sign-In')),
          backgroundColor: AppTheme.errorRed,
        ),
      );
    } finally {
      if (mounted) {
        setState(() {
          isLoading = false;
        });
      }
    }
  }

  String _friendlyError(Object error, String action) {
    final message = error.toString();
    if (message.toLowerCase().contains('row-level security') ||
        message.toLowerCase().contains('rls')) {
      return 'Unable to access farmer details because of database permissions.';
    }
    return '$action failed: $message';
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark.copyWith(
        statusBarColor: Colors.transparent,
        systemNavigationBarColor: const Color(0xFF034E13),
        systemNavigationBarIconBrightness: Brightness.light,
      ),
      child: Scaffold(
        backgroundColor: const Color(0xFFD9EFFC),
        body: LayoutBuilder(
          builder: (context, constraints) {
            final screenHeight = constraints.maxHeight;
            final screenWidth = constraints.maxWidth;
            final isCompact = screenHeight < 680;
            final bottomInset = MediaQuery.paddingOf(context).bottom;
            final topInset = MediaQuery.paddingOf(context).top;

            final waveSectionHeight = (screenHeight * 0.34).clamp(236.0, 315.0);
            final logoHeight = (screenHeight * 0.145).clamp(84.0, 132.0);
            final brandFontSize = (screenWidth * 0.135).clamp(40.0, 56.0);
            final subtitleFontSize = (screenWidth * 0.043).clamp(14.5, 18.0);
            final taglineFontSize = (screenWidth * 0.047).clamp(16.0, 19.5);
            final buttonHeight = isCompact ? 52.0 : 60.0;
            final horizontalPad = (screenWidth * 0.072).clamp(20.0, 36.0);

            return Stack(
              fit: StackFit.expand,
              children: [
                // Background: light blue sky + realistic golden rice paddy field.
                Positioned(
                  top: 0,
                  left: 0,
                  right: 0,
                  bottom: bottomInset + waveSectionHeight * 0.72,
                  child: Image.asset(
                    'assets/images/rice_field_bg.png',
                    fit: BoxFit.cover,
                    alignment: const Alignment(0, 0.35),
                    filterQuality: FilterQuality.high,
                  ),
                ),

                // Atmospheric light-blue sky veil over the upper area for crisp
                // branding contrast while keeping the golden rice field vivid.
                Positioned(
                  top: 0,
                  left: 0,
                  right: 0,
                  bottom: bottomInset + waveSectionHeight * 0.72,
                  child: const DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        stops: [0.0, 0.22, 0.44, 0.57, 0.70],
                        colors: [
                          Color(0xA6BFE5FC),
                          Color(0xCCEAF6FE),
                          Color(0xD9F4FAFE),
                          Color(0x73FFFFFF),
                          Color(0x00FFFFFF),
                        ],
                      ),
                    ),
                  ),
                ),

                // Top branding overlay (logo, RiceCare title, subtitle, tagline).
                Positioned(
                  top: topInset + (isCompact ? 16 : screenHeight * 0.045),
                  left: 16,
                  right: 16,
                  child: Center(
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 460),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          // Golden rice stalk & green leaf emblem blended seamlessly.
                          SizedBox(
                            height: logoHeight,
                            child: MultiplyBlend(
                              child: Transform.translate(
                                offset: Offset(logoHeight * 0.04, 0),
                                child: Image.asset(
                                  'assets/images/ricecare_logo.png',
                                  fit: BoxFit.contain,
                                  filterQuality: FilterQuality.high,
                                ),
                              ),
                            ),
                          ),
                          SizedBox(height: isCompact ? 0 : 2),

                          // Bold italic two-tone "RiceCare" wordmark.
                          FittedBox(
                            fit: BoxFit.scaleDown,
                            child: RichText(
                              textAlign: TextAlign.center,
                              text: TextSpan(
                                style: TextStyle(
                                  fontSize: brandFontSize,
                                  fontWeight: FontWeight.w900,
                                  fontStyle: FontStyle.italic,
                                  letterSpacing: -1.4,
                                  height: 0.98,
                                ),
                                children: const [
                                  TextSpan(
                                    text: 'Rice',
                                    style: TextStyle(color: Color(0xFF0A4D18)),
                                  ),
                                  TextSpan(
                                    text: 'Care',
                                    style: TextStyle(color: Color(0xFF45A31E)),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          const SizedBox(height: 2),

                          // Decorative double-leaf wave under the title.
                          RiceCareLeafSwoosh(
                            width: (screenWidth * 0.52).clamp(165.0, 230.0),
                            height: isCompact ? 18 : 22,
                          ),
                          SizedBox(height: isCompact ? 8 : 12),

                          // Subtitle.
                          Text(
                            'Rice Disease Identification System',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: subtitleFontSize,
                              fontWeight: FontWeight.w700,
                              color: const Color(0xFF56605B),
                              letterSpacing: -0.2,
                            ),
                          ),
                          SizedBox(height: isCompact ? 8 : 12),

                          // Tagline with tapered green accent stroke underneath.
                          Text(
                            'Healthy Rice, Better Tomorrow',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: taglineFontSize,
                              fontWeight: FontWeight.w800,
                              fontStyle: FontStyle.italic,
                              color: const Color(0xFF0C5F1E),
                              letterSpacing: -0.1,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Padding(
                            padding: const EdgeInsets.only(right: 12),
                            child: TaglineAccentStroke(
                              width: (screenWidth * 0.42).clamp(130.0, 180.0),
                              height: 9,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

                // Bottom layered green waves, Google Sign-In button, and footer.
                Positioned(
                  left: 0,
                  right: 0,
                  bottom: 0,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      SizedBox(
                        width: double.infinity,
                        height: waveSectionHeight,
                        child: CustomPaint(
                          painter: const LoginBottomWavesPainter(),
                          child: Padding(
                            padding: EdgeInsets.symmetric(
                              horizontal: horizontalPad,
                            ),
                            child: Column(
                              children: [
                                // Space above button within the main green wave band.
                                SizedBox(
                                  height:
                                      waveSectionHeight *
                                      (isCompact ? 0.27 : 0.29),
                                ),

                                // Centered white rounded Google Sign-In button.
                                ConstrainedBox(
                                  constraints: const BoxConstraints(
                                    maxWidth: 420,
                                  ),
                                  child: Container(
                                    width: double.infinity,
                                    height: buttonHeight,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(
                                        buttonHeight / 2,
                                      ),
                                      boxShadow: [
                                        BoxShadow(
                                          color: AppTheme.darkGreen.withValues(
                                            alpha: 0.22,
                                          ),
                                          blurRadius: 18,
                                          offset: const Offset(0, 7),
                                        ),
                                      ],
                                    ),
                                    child: Material(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(
                                        buttonHeight / 2,
                                      ),
                                      clipBehavior: Clip.antiAlias,
                                      child: InkWell(
                                        onTap: isLoading
                                            ? null
                                            : _handleGoogleSignIn,
                                        splashColor: AppTheme.lightGreen,
                                        highlightColor: AppTheme.softGreenTint,
                                        child: Padding(
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 24,
                                          ),
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            children: [
                                              if (isLoading)
                                                const SizedBox(
                                                  width: 24,
                                                  height: 24,
                                                  child:
                                                      CircularProgressIndicator(
                                                        strokeWidth: 2.5,
                                                        color: AppTheme
                                                            .primaryGreen,
                                                      ),
                                                )
                                              else
                                                const GoogleLogoMark(size: 28),
                                              const SizedBox(width: 16),
                                              Container(
                                                width: 1.2,
                                                height: 24,
                                                color: const Color(0xFF4C7B56),
                                              ),
                                              const SizedBox(width: 16),
                                              Flexible(
                                                child: Text(
                                                  isLoading
                                                      ? 'Signing in...'
                                                      : 'Continue with Google',
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                  style: TextStyle(
                                                    fontSize: isCompact
                                                        ? 16.5
                                                        : 18,
                                                    fontWeight: FontWeight.w700,
                                                    color: const Color(
                                                      0xFF0D4E1A,
                                                    ),
                                                    letterSpacing: -0.2,
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),

                                const Spacer(),

                                // University and faculty branding inside the
                                // dark-green footer band, clear of system nav bar.
                                Padding(
                                  padding: EdgeInsets.only(
                                    bottom: isCompact ? 10 : 14,
                                  ),
                                  child: Center(
                                    child: ConstrainedBox(
                                      constraints: const BoxConstraints(
                                        maxWidth: 420,
                                      ),
                                      child: SizedBox(
                                        width: double.infinity,
                                        child: Column(
                                          mainAxisSize: MainAxisSize.min,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.center,
                                          children: [
                                            Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.center,
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.center,
                                              children: [
                                                Expanded(
                                                  child: Container(
                                                    height: 1,
                                                    color: Colors.white
                                                        .withValues(
                                                          alpha: 0.72,
                                                        ),
                                                  ),
                                                ),
                                                const SizedBox(width: 10),
                                                Flexible(
                                                  flex: 8,
                                                  child: FittedBox(
                                                    fit: BoxFit.scaleDown,
                                                    alignment: Alignment.center,
                                                    child: Text(
                                                      'South Eastern University of Sri Lanka',
                                                      textAlign:
                                                          TextAlign.center,
                                                      maxLines: 1,
                                                      style: TextStyle(
                                                        fontSize: isCompact
                                                            ? 12.5
                                                            : 13.5,
                                                        fontWeight:
                                                            FontWeight.w700,
                                                        color: Colors.white,
                                                        letterSpacing: 0.1,
                                                        height: 1.2,
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                                const SizedBox(width: 10),
                                                Expanded(
                                                  child: Container(
                                                    height: 1,
                                                    color: Colors.white
                                                        .withValues(
                                                          alpha: 0.72,
                                                        ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                            SizedBox(height: isCompact ? 4 : 5),
                                            Center(
                                              child: FittedBox(
                                                fit: BoxFit.scaleDown,
                                                alignment: Alignment.center,
                                                child: Text(
                                                  'Faculty of Technology',
                                                  textAlign: TextAlign.center,
                                                  maxLines: 1,
                                                  style: TextStyle(
                                                    fontSize: isCompact
                                                        ? 11.5
                                                        : 12.5,
                                                    fontWeight: FontWeight.w700,
                                                    color: Colors.white,
                                                    letterSpacing: 0.1,
                                                    height: 1.2,
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      if (bottomInset > 0)
                        Container(
                          width: double.infinity,
                          height: bottomInset,
                          color: const Color(0xFF034E13),
                        ),
                    ],
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

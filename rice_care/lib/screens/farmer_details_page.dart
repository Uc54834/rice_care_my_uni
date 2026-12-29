import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../services/auth_service.dart';
import '../theme/app_theme.dart';
import '../widgets/app_back_button.dart';
import '../widgets/login_decorations.dart';
import 'login_page.dart';
import 'paddy_field_details_page.dart';

enum _RegistrationLanguage {
  english('EN', 'English'),
  sinhala('සිං', 'සිංහල'),
  tamil('த', 'தமிழ்');

  final String shortLabel;
  final String displayName;

  const _RegistrationLanguage(this.shortLabel, this.displayName);
}

class _FarmerRegistrationCopy {
  final String stepLabel;
  final String personalDetails;
  final String bannerTitle;
  final String bannerSubtitle;
  final String sectionTitle;
  final String sectionInstruction;
  final String nicLabel;
  final String nicHelper;
  final String nicHint;
  final String nicEmptyError;
  final String nicInvalidError;
  final String nameLabel;
  final String nameHint;
  final String nameEmptyError;
  final String ageLabel;
  final String ageHint;
  final String ageInvalidError;
  final String securityMessage;
  final String continueButton;
  final String savingLabel;
  final String savedSuccess;
  final String duplicateNicError;
  final String permissionDeniedError;
  final String saveErrorPrefix;
  final String noUserError;

  const _FarmerRegistrationCopy({
    required this.stepLabel,
    required this.personalDetails,
    required this.bannerTitle,
    required this.bannerSubtitle,
    required this.sectionTitle,
    required this.sectionInstruction,
    required this.nicLabel,
    required this.nicHelper,
    required this.nicHint,
    required this.nicEmptyError,
    required this.nicInvalidError,
    required this.nameLabel,
    required this.nameHint,
    required this.nameEmptyError,
    required this.ageLabel,
    required this.ageHint,
    required this.ageInvalidError,
    required this.securityMessage,
    required this.continueButton,
    required this.savingLabel,
    required this.savedSuccess,
    required this.duplicateNicError,
    required this.permissionDeniedError,
    required this.saveErrorPrefix,
    required this.noUserError,
  });

  static _FarmerRegistrationCopy forLanguage(_RegistrationLanguage language) {
    switch (language) {
      case _RegistrationLanguage.sinhala:
        return const _FarmerRegistrationCopy(
          stepLabel: 'පියවර 1 / 2',
          personalDetails: 'පෞද්ගලික විස්තර',
          bannerTitle: 'ගොවි ලියාපදිංචිය',
          bannerSubtitle: 'ඔබ පිළිබඳව තවදුරටත් දැනගනිමු',
          sectionTitle: 'පෞද්ගලික තොරතුරු',
          sectionInstruction:
              'ඔබගේ විස්තර NIC කාඩ්පතෙහි ආකාරයෙන් ඇතුළත් කරන්න.',
          nicLabel: 'ජාතික හැඳුනුම්පත් අංකය',
          nicHelper: 'පැරණි හෝ නව ආකාරය',
          nicHint: 'උදා. 123456789V හෝ 200012345678',
          nicEmptyError: 'කරුණාකර ඔබගේ ජාතික හැඳුනුම්පත් අංකය ඇතුළත් කරන්න',
          nicInvalidError:
              'වලංගු ශ්‍රී ලාංකික ජාතික හැඳුනුම්පත් අංකයක් ඇතුළත් කරන්න',
          nameLabel: 'ගොවියාගේ නම',
          nameHint: 'ඔබගේ සම්පූර්ණ නම ඇතුළත් කරන්න',
          nameEmptyError: 'කරුණාකර ගොවියාගේ නම ඇතුළත් කරන්න',
          ageLabel: 'ගොවියාගේ වයස (වසර)',
          ageHint: 'ඔබගේ වයස ඇතුළත් කරන්න',
          ageInvalidError: '1 සිට 120 දක්වා වයසක් ඇතුළත් කරන්න',
          securityMessage:
              'ඔබගේ පෞද්ගලික තොරතුරු RiceCare ගිණුමේ ආරක්ෂිතව සුරකිනු ලැබේ.',
          continueButton: 'ඉදිරියට',
          savingLabel: 'සුරකිමින් පවතී...',
          savedSuccess: 'ගොවි තොරතුරු සාර්ථකව සුරකින ලදී',
          duplicateNicError:
              'මෙම ජාතික හැඳුනුම්පත් අංකය දැනටමත් ලියාපදිංචි කර ඇත.',
          permissionDeniedError: 'අවසරය ප්‍රතික්ෂේප විය. ඔබට ඔබගේම ගොවි තොරතුරු පමණක් සුරැකිය හැක.',
          saveErrorPrefix: 'ගොවි තොරතුරු සුරැකීමට නොහැකි විය',
          noUserError:
              'සත්‍යාපිත පරිශීලකයෙකු හමු නොවීය. කරුණාකර නැවත පිවිසෙන්න.',
        );
      case _RegistrationLanguage.tamil:
        return const _FarmerRegistrationCopy(
          stepLabel: 'படி 1 / 2',
          personalDetails: 'தனிப்பட்ட விவரங்கள்',
          bannerTitle: 'விவசாயி பதிவு',
          bannerSubtitle: 'உங்களைப் பற்றி மேலும் அறிந்து கொள்வோம்',
          sectionTitle: 'தனிப்பட்ட தகவல்கள்',
          sectionInstruction: 'உங்கள் விவரங்களை NIC அட்டையின் படி உள்ளிடவும்.',
          nicLabel: 'தேசிய அடையாள அட்டை எண்',
          nicHelper: 'பழைய அல்லது புதிய வடிவம்',
          nicHint: 'எ.கா. 123456789V அல்லது 200012345678',
          nicEmptyError: 'உங்கள் தேசிய அடையாள அட்டை எண்ணை உள்ளிடவும்',
          nicInvalidError: 'சரியான இலங்கை தேசிய அடையாள அட்டை எண்ணை உள்ளிடவும்',
          nameLabel: 'விவசாயியின் பெயர்',
          nameHint: 'உங்கள் முழுப் பெயரை உள்ளிடவும்',
          nameEmptyError: 'விவசாயியின் பெயரை உள்ளிடவும்',
          ageLabel: 'விவசாயியின் வயது (ஆண்டுகள்)',
          ageHint: 'உங்கள் வயதை உள்ளிடவும்',
          ageInvalidError: '1 முதல் 120 வரையிலான வயதை உள்ளிடவும்',
          securityMessage: 'உங்கள் தனிப்பட்ட தகவல்கள் RiceCare கணக்கில் பாதுகாப்பாக சேமிக்கப்படும்.',
          continueButton: 'தொடர்க',
          savingLabel: 'சேமிக்கப்படுகிறது...',
          savedSuccess: 'விவசாயி விவரங்கள் வெற்றிகரமாக சேமிக்கப்பட்டன',
          duplicateNicError: 'இந்த NIC எண் ஏற்கனவே பதிவு செய்யப்பட்டுள்ளது.',
          permissionDeniedError: 'அனுமதி மறுக்கப்பட்டது. உங்கள் சொந்த விவசாயி விவரங்களை மட்டுமே சேமிக்க முடியும்.',
          saveErrorPrefix: 'விவசாயி விவரங்களை சேமிக்க முடியவில்லை',
          noUserError: 'அங்கீகரிக்கப்பட்ட பயனர் இல்லை. மீண்டும் உள்நுழையவும்.',
        );
      case _RegistrationLanguage.english:
        return const _FarmerRegistrationCopy(
          stepLabel: 'Step 1 of 2',
          personalDetails: 'Personal Details',
          bannerTitle: 'Farmer Registration',
          bannerSubtitle: "Let's get to know you better",
          sectionTitle: 'Personal Information',
          sectionInstruction: 'Enter your details as on your NIC card.',
          nicLabel: 'NIC Number',
          nicHelper: 'Old or New format',
          nicHint: 'e.g. 123456789V or 200012345678',
          nicEmptyError: 'Please enter your NIC number',
          nicInvalidError: 'Enter a valid Sri Lankan NIC number',
          nameLabel: "Farmer's Name",
          nameHint: 'Enter your full name',
          nameEmptyError: 'Please enter the farmer name',
          ageLabel: 'Farmer Age (Years)',
          ageHint: 'Enter your age',
          ageInvalidError: 'Enter an age between 1 and 120',
          securityMessage: 'Your personal details are securely saved to your RiceCare account.',
          continueButton: 'Continue',
          savingLabel: 'Saving...',
          savedSuccess: 'Farmer details saved successfully',
          duplicateNicError: 'This NIC number is already registered.',
          permissionDeniedError:
              'Permission denied. You can only save your own farmer details.',
          saveErrorPrefix: 'Could not save farmer details',
          noUserError: 'No authenticated user found. Please log in again.',
        );
    }
  }
}

class FarmerDetailsPage extends StatefulWidget {
  const FarmerDetailsPage({super.key});

  @override
  State<FarmerDetailsPage> createState() => _FarmerDetailsPageState();
}

class _FarmerDetailsPageState extends State<FarmerDetailsPage> {
  final _formKey = GlobalKey<FormState>();
  final _authService = AuthService();
  final _nicController = TextEditingController();
  final _nameController = TextEditingController();
  final _ageController = TextEditingController();

  _RegistrationLanguage _selectedLanguage = _RegistrationLanguage.english;
  bool _isSaving = false;
  bool _isSigningOut = false;
  bool _submitted = false;

  _FarmerRegistrationCopy get _copy =>
      _FarmerRegistrationCopy.forLanguage(_selectedLanguage);

  @override
  void dispose() {
    _nicController.dispose();
    _nameController.dispose();
    _ageController.dispose();
    super.dispose();
  }

  bool _isValidSriLankanNic(String value) {
    final nic = value.trim().toUpperCase();
    final oldNic = RegExp(r'^[0-9]{9}[VX]$');
    final newNic = RegExp(r'^[0-9]{12}$');
    return oldNic.hasMatch(nic) || newNic.hasMatch(nic);
  }

  String _friendlyDatabaseError(Object error) {
    final copy = _copy;
    if (error is PostgrestException) {
      if (error.code == '23505' ||
          error.message.toLowerCase().contains('duplicate') ||
          error.message.toLowerCase().contains('unique')) {
        return copy.duplicateNicError;
      }
      if (error.code == '42501' ||
          error.message.toLowerCase().contains('row-level security')) {
        return copy.permissionDeniedError;
      }
      return '${copy.saveErrorPrefix}: ${error.message}';
    }

    final message = error.toString();
    if (message.toLowerCase().contains('duplicate') ||
        message.toLowerCase().contains('23505')) {
      return copy.duplicateNicError;
    }
    return '${copy.saveErrorPrefix}: $message';
  }

  Future<void> _saveFarmerDetails() async {
    if (_isSaving) return;

    if (!_submitted) {
      setState(() => _submitted = true);
    }
    if (!_formKey.currentState!.validate()) return;

    FocusScope.of(context).unfocus();
    setState(() => _isSaving = true);

    try {
      final supabase = Supabase.instance.client;
      final user = supabase.auth.currentUser;
      if (user == null) {
        throw Exception(_copy.noUserError);
      }

      final existing = await supabase
          .from('farmer_details')
          .select('user_id')
          .eq('user_id', user.id)
          .maybeSingle();

      if (!mounted) return;

      if (existing != null) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const PaddyFieldDetailsPage()),
        );
        return;
      }

      await supabase.from('farmer_details').insert({
        'user_id': user.id,
        'nic_number': _nicController.text.trim().toUpperCase(),
        'farmer_name': _nameController.text.trim(),
        'farmer_age': int.parse(_ageController.text.trim()),
      });

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Row(
            children: [
              const Icon(
                Icons.check_circle_outline,
                color: Colors.white,
                size: 20,
              ),
              const SizedBox(width: 10),
              Expanded(child: Text(_copy.savedSuccess)),
            ],
          ),
          backgroundColor: AppTheme.primaryGreen,
        ),
      );

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const PaddyFieldDetailsPage()),
      );
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Row(
            children: [
              const Icon(Icons.error_outline, color: Colors.white, size: 20),
              const SizedBox(width: 10),
              Expanded(child: Text(_friendlyDatabaseError(error))),
            ],
          ),
          backgroundColor: AppTheme.errorRed,
        ),
      );
    } finally {
      if (mounted) setState(() => _isSaving = false);
    }
  }

  void _onLanguageSelected(_RegistrationLanguage language) {
    if (_selectedLanguage == language) return;
    setState(() => _selectedLanguage = language);
    if (_submitted) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          _formKey.currentState?.validate();
        }
      });
    }
  }

  Future<void> _handleBackToLogin() async {
    if (_isSigningOut || _isSaving) return;
    setState(() => _isSigningOut = true);

    try {
      await _authService.signOut();
      if (!mounted) return;

      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (_) => const LoginPage()),
        (route) => false,
      );
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Row(
            children: [
              const Icon(Icons.error_outline, color: Colors.white, size: 20),
              const SizedBox(width: 10),
              Expanded(child: Text('Could not sign out: $error')),
            ],
          ),
          backgroundColor: AppTheme.errorRed,
        ),
      );
    } finally {
      if (mounted) setState(() => _isSigningOut = false);
    }
  }

  Widget _buildHeader(double topInset) {
    return SizedBox(
      width: double.infinity,
      child: CustomPaint(
        painter: const _HeaderWavePainter(),
        child: Padding(
          padding: EdgeInsets.fromLTRB(14, topInset + 10, 14, 12),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              AppBackButton(
                tooltip: 'Back',
                onPressed: _isSigningOut ? null : _handleBackToLogin,
              ),
              const SizedBox(width: 12),
              // Existing RiceCare logo blended seamlessly on light green header.
              SizedBox(
                width: 38,
                height: 38,
                child: MultiplyBlend(
                  child: Image.asset(
                    'assets/images/ricecare_logo.png',
                    fit: BoxFit.contain,
                    filterQuality: FilterQuality.high,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              const Expanded(
                child: Text(
                  'RiceCare',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w900,
                    fontStyle: FontStyle.italic,
                    color: AppTheme.darkGreen,
                    letterSpacing: -0.6,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              _LanguageSwitcher(
                selectedLanguage: _selectedLanguage,
                onSelected: _onLanguageSelected,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFarmerBanner(_FarmerRegistrationCopy copy, bool isCompact) {
    final avatarSize = isCompact ? 80.0 : 94.0;
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: const LinearGradient(
          colors: [Color(0xFF0A5C22), Color(0xFF0E742B), Color(0xFF095720)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: [
          BoxShadow(
            color: AppTheme.darkGreen.withValues(alpha: 0.22),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: Stack(
          children: [
            // Existing dark-green layered wave + golden rice decoration.
            Positioned.fill(
              child: Image.asset(
                'assets/images/decorations/top_rice.png',
                fit: BoxFit.cover,
                alignment: Alignment.centerRight,
                filterQuality: FilterQuality.high,
              ),
            ),
            // Soft left-side scrim so text remains crisp over the artwork.
            Positioned.fill(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.centerLeft,
                    end: Alignment.centerRight,
                    stops: const [0.0, 0.56, 0.85, 1.0],
                    colors: [
                      const Color(0xFF08541F).withValues(alpha: 0.90),
                      const Color(0xFF0B6727).withValues(alpha: 0.72),
                      const Color(0xFF0B6727).withValues(alpha: 0.14),
                      Colors.transparent,
                    ],
                  ),
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.fromLTRB(
                isCompact ? 12 : 14,
                isCompact ? 13 : 15,
                isCompact ? 12 : 16,
                isCompact ? 13 : 15,
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  // Farmer cartoon inside circular frame.
                  // farmer.png (875x1798) has transparent vertical padding
                  // around an 824x828 circle centered at (436, 858).
                  Container(
                    width: avatarSize,
                    height: avatarSize,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.white,
                      border: Border.all(
                        color: Colors.white.withValues(alpha: 0.95),
                        width: 2.5,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.18),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: ClipOval(
                      child: Transform.scale(
                        scale: 1.04,
                        child: Image.asset(
                          'assets/images/decorations/farmer.png',
                          fit: BoxFit.cover,
                          alignment: const Alignment(0, -0.089),
                          filterQuality: FilterQuality.high,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Container(
                    width: 1.1,
                    height: isCompact ? 64 : 74,
                    color: Colors.white.withValues(alpha: 0.42),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Padding(
                      padding: EdgeInsets.only(right: isCompact ? 10 : 28),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            copy.bannerTitle,
                            style: TextStyle(
                              fontSize: isCompact ? 18 : 20,
                              fontWeight: FontWeight.w800,
                              color: Colors.white,
                              height: 1.2,
                              letterSpacing: -0.2,
                            ),
                          ),
                          const SizedBox(height: 5),
                          Text(
                            copy.bannerSubtitle,
                            style: TextStyle(
                              fontSize: isCompact ? 12.5 : 13.5,
                              fontWeight: FontWeight.w500,
                              color: Colors.white.withValues(alpha: 0.94),
                              height: 1.3,
                            ),
                          ),
                        ],
                      ),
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

  InputDecoration _buildFieldDecoration({
    required String hintText,
    required IconData icon,
  }) {
    const borderColor = Color(0xFFD2DDD4);
    return InputDecoration(
      hintText: hintText,
      filled: true,
      fillColor: Colors.white,
      isDense: true,
      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
      hintStyle: const TextStyle(
        color: Color(0xFF7D8C80),
        fontSize: 14,
        fontWeight: FontWeight.w400,
      ),
      prefixIcon: Padding(
        padding: const EdgeInsets.only(left: 12, right: 10),
        child: Icon(icon, size: 22, color: const Color(0xFF0F7A29)),
      ),
      prefixIconConstraints: const BoxConstraints(minWidth: 44, minHeight: 44),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(13),
        borderSide: const BorderSide(color: borderColor, width: 1.1),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(13),
        borderSide: const BorderSide(color: borderColor, width: 1.1),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(13),
        borderSide: const BorderSide(color: Color(0xFF0F7A29), width: 1.5),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(13),
        borderSide: const BorderSide(color: AppTheme.errorRed, width: 1.2),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(13),
        borderSide: const BorderSide(color: AppTheme.errorRed, width: 1.5),
      ),
    );
  }

  Widget _buildPersonalInfoCard(_FarmerRegistrationCopy copy, bool isCompact) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppTheme.surfaceWhite,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFDDE7DF)),
        boxShadow: [
          BoxShadow(
            color: AppTheme.darkGreen.withValues(alpha: 0.055),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Card header with light-green diagonal accent, illustration & divider.
            CustomPaint(
              painter: const _CardHeaderWavePainter(),
              child: Padding(
                padding: EdgeInsets.fromLTRB(
                  isCompact ? 12 : 16,
                  isCompact ? 12 : 14,
                  isCompact ? 12 : 16,
                  isCompact ? 10 : 12,
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    SizedBox(
                      width: isCompact ? 76 : 90,
                      height: isCompact ? 62 : 72,
                      child: Image.asset(
                        'assets/images/decorations/personal_information.png',
                        fit: BoxFit.contain,
                        filterQuality: FilterQuality.high,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Container(
                      width: 1.4,
                      height: isCompact ? 48 : 54,
                      color: AppTheme.darkGreen.withValues(alpha: 0.42),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        copy.sectionTitle,
                        style: TextStyle(
                          fontSize: isCompact ? 17.5 : 19,
                          fontWeight: FontWeight.w800,
                          color: const Color(0xFF0E4D1B),
                          height: 1.2,
                          letterSpacing: -0.25,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.fromLTRB(
                isCompact ? 14 : 16,
                10,
                isCompact ? 14 : 16,
                isCompact ? 16 : 18,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    copy.sectionInstruction,
                    style: const TextStyle(
                      fontSize: 13.5,
                      color: Color(0xFF3E4F42),
                      height: 1.35,
                    ),
                  ),
                  const SizedBox(height: 10),
                  const Divider(height: 1, color: Color(0xFFE7EFE8)),
                  const SizedBox(height: 13),

                  // Field 1: NIC Number
                  _buildLocalizedFieldLabel(
                    label: copy.nicLabel,
                    helperText: copy.nicHelper,
                  ),
                  TextFormField(
                    controller: _nicController,
                    enabled: !_isSaving,
                    textCapitalization: TextCapitalization.characters,
                    textInputAction: TextInputAction.next,
                    inputFormatters: [
                      FilteringTextInputFormatter.allow(RegExp(r'[0-9vVxX]')),
                      LengthLimitingTextInputFormatter(12),
                    ],
                    decoration: _buildFieldDecoration(
                      hintText: copy.nicHint,
                      icon: Icons.badge_outlined,
                    ),
                    validator: (value) {
                      final nic = value?.trim() ?? '';
                      if (nic.isEmpty) {
                        return copy.nicEmptyError;
                      }
                      if (!_isValidSriLankanNic(nic)) {
                        return copy.nicInvalidError;
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 13),

                  // Field 2: Farmer's Name
                  _buildLocalizedFieldLabel(label: copy.nameLabel),
                  TextFormField(
                    controller: _nameController,
                    enabled: !_isSaving,
                    textCapitalization: TextCapitalization.words,
                    textInputAction: TextInputAction.next,
                    autofillHints: const [AutofillHints.name],
                    decoration: _buildFieldDecoration(
                      hintText: copy.nameHint,
                      icon: Icons.person_outline_rounded,
                    ),
                    validator: (value) => value == null || value.trim().isEmpty
                        ? copy.nameEmptyError
                        : null,
                  ),
                  const SizedBox(height: 13),

                  // Field 3: Farmer Age (Years)
                  _buildLocalizedFieldLabel(label: copy.ageLabel),
                  TextFormField(
                    controller: _ageController,
                    enabled: !_isSaving,
                    keyboardType: TextInputType.number,
                    textInputAction: TextInputAction.done,
                    inputFormatters: [
                      FilteringTextInputFormatter.digitsOnly,
                      LengthLimitingTextInputFormatter(3),
                    ],
                    onFieldSubmitted: (_) => _saveFarmerDetails(),
                    decoration: _buildFieldDecoration(
                      hintText: copy.ageHint,
                      icon: Icons.calendar_today_outlined,
                    ),
                    validator: (value) {
                      final age = int.tryParse(value?.trim() ?? '');
                      if (age == null || age < 1 || age > 120) {
                        return copy.ageInvalidError;
                      }
                      return null;
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLocalizedFieldLabel({
    required String label,
    String? helperText,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 7),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontSize: 14.5,
              fontWeight: FontWeight.w700,
              color: AppTheme.textPrimary,
              height: 1.3,
            ),
          ),
          if (helperText != null) ...[
            const SizedBox(height: 2),
            Text(
              helperText,
              style: const TextStyle(
                fontSize: 12,
                color: AppTheme.textSecondary,
                height: 1.25,
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildSecurityCard(_FarmerRegistrationCopy copy) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
      decoration: BoxDecoration(
        color: AppTheme.lightGreen,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFFCDE3D1)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const Icon(
            Icons.verified_user_outlined,
            size: 24,
            color: AppTheme.primaryGreen,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              copy.securityMessage,
              style: const TextStyle(
                fontSize: 13,
                color: AppTheme.textPrimary,
                height: 1.35,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildContinueButton(_FarmerRegistrationCopy copy) {
    return Container(
      width: double.infinity,
      height: 54,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(27),
        gradient: LinearGradient(
          colors: _isSaving
              ? [
                  AppTheme.primaryGreen.withValues(alpha: 0.65),
                  AppTheme.darkGreen.withValues(alpha: 0.65),
                ]
              : const [Color(0xFF0A6620), Color(0xFF157D2D), Color(0xFF0A6620)],
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
        ),
        boxShadow: [
          BoxShadow(
            color: AppTheme.darkGreen.withValues(alpha: 0.22),
            blurRadius: 12,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(27),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: _isSaving ? null : _saveFarmerDetails,
          child: Center(
            child: _isSaving
                ? Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2.2,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Text(
                        copy.savingLabel,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  )
                : Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        copy.continueButton,
                        style: const TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                          letterSpacing: 0.2,
                        ),
                      ),
                      const SizedBox(width: 8),
                      const Icon(
                        Icons.arrow_forward_rounded,
                        size: 22,
                        color: Colors.white,
                      ),
                    ],
                  ),
          ),
        ),
      ),
    );
  }

  Widget _buildBottomWave(double bottomInset) {
    return Container(
      width: double.infinity,
      color: const Color(0xFF127024),
      child: Stack(
        alignment: Alignment.bottomCenter,
        children: [
          Padding(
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
                  // Blend the top edge seamlessly into the page background.
                  const Positioned(
                    top: 0,
                    left: 0,
                    right: 0,
                    height: 18,
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [Color(0xFFF3F8F3), Color(0x00F3F8F3)],
                        ),
                      ),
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

  @override
  Widget build(BuildContext context) {
    final copy = _copy;
    final mediaPadding = MediaQuery.paddingOf(context);
    final viewInsetsBottom = MediaQuery.viewInsetsOf(context).bottom;
    final isCompact = MediaQuery.sizeOf(context).width < 360;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark.copyWith(
        statusBarColor: Colors.transparent,
        systemNavigationBarColor: const Color(0xFF0A6620),
        systemNavigationBarIconBrightness: Brightness.light,
      ),
      child: Scaffold(
        backgroundColor: const Color(0xFFF3F8F3),
        resizeToAvoidBottomInset: true,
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
                      _buildHeader(mediaPadding.top),
                      Expanded(
                        child: Padding(
                          padding: EdgeInsets.fromLTRB(
                            isCompact ? 12 : 16,
                            6,
                            isCompact ? 12 : 16,
                            10,
                          ),
                          child: Center(
                            child: ConstrainedBox(
                              constraints: const BoxConstraints(maxWidth: 520),
                              child: Form(
                                key: _formKey,
                                autovalidateMode: _submitted
                                    ? AutovalidateMode.onUserInteraction
                                    : AutovalidateMode.disabled,
                                child: Column(
                                  crossAxisAlignment:
                                      CrossAxisAlignment.stretch,
                                  children: [
                                    _buildFarmerBanner(copy, isCompact),
                                    const SizedBox(height: 14),
                                    _buildPersonalInfoCard(copy, isCompact),
                                    const SizedBox(height: 14),
                                    _buildSecurityCard(copy),
                                    const SizedBox(height: 16),
                                    _buildContinueButton(copy),
                                  ],
                                ),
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

/// Compact pill language selector allowing instant switching between
/// Sinhala, Tamil, and English on the Farmer Registration screen.
class _LanguageSwitcher extends StatelessWidget {
  final _RegistrationLanguage selectedLanguage;
  final ValueChanged<_RegistrationLanguage> onSelected;

  const _LanguageSwitcher({
    required this.selectedLanguage,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(3),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.92),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppTheme.borderGreen),
        boxShadow: [
          BoxShadow(
            color: AppTheme.darkGreen.withValues(alpha: 0.06),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: _RegistrationLanguage.values.map((language) {
          final isSelected = language == selectedLanguage;
          return GestureDetector(
            onTap: () => onSelected(language),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 180),
              padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
              decoration: BoxDecoration(
                color: isSelected
                    ? const Color(0xFF0A6620)
                    : Colors.transparent,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Text(
                language.shortLabel,
                style: TextStyle(
                  fontSize: 11.5,
                  fontWeight: FontWeight.w700,
                  color: isSelected ? Colors.white : AppTheme.darkGreen,
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}

/// Subtle light-green curved wave behind the RiceCare header.
class _HeaderWavePainter extends CustomPainter {
  const _HeaderWavePainter();

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    final bgPaint = Paint()
      ..shader = const LinearGradient(
        colors: [Color(0xFFF6FBF6), Color(0xFFEDF7EE)],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ).createShader(Rect.fromLTWH(0, 0, w, h));
    canvas.drawRect(Rect.fromLTWH(0, 0, w, h), bgPaint);

    final wavePath = Path()
      ..moveTo(w * 0.35, h)
      ..quadraticBezierTo(w * 0.62, h * 0.85, w * 0.78, h * 0.35)
      ..quadraticBezierTo(w * 0.88, h * 0.05, w, h * 0.08)
      ..lineTo(w, h)
      ..close();
    final wavePaint = Paint()
      ..color = const Color(0xFF9CD98B).withValues(alpha: 0.42);
    canvas.drawPath(wavePath, wavePaint);

    final highlightPath = Path()
      ..moveTo(w * 0.56, h)
      ..quadraticBezierTo(w * 0.78, h * 0.72, w, h * 0.45)
      ..lineTo(w, h)
      ..close();
    final highlightPaint = Paint()
      ..color = const Color(0xFFB7E5A9).withValues(alpha: 0.36);
    canvas.drawPath(highlightPath, highlightPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

/// Subtle curved green wave accent behind the Personal Information card header.
class _CardHeaderWavePainter extends CustomPainter {
  const _CardHeaderWavePainter();

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    final bgPaint = Paint()..color = const Color(0xFFF7FBF7);
    canvas.drawRect(Rect.fromLTWH(0, 0, w, h), bgPaint);

    final wavePath = Path()
      ..moveTo(w * 0.45, h)
      ..lineTo(w, h * 0.08)
      ..lineTo(w, h)
      ..close();
    final wavePaint = Paint()
      ..shader = LinearGradient(
        colors: [
          const Color(0xFFCDE9C5).withValues(alpha: 0.45),
          const Color(0xFFB3DDA8).withValues(alpha: 0.58),
        ],
        begin: Alignment.bottomLeft,
        end: Alignment.topRight,
      ).createShader(Rect.fromLTWH(w * 0.4, 0, w * 0.6, h));
    canvas.drawPath(wavePath, wavePaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

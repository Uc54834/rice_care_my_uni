import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../theme/app_theme.dart';
import '../widgets/app_language_selector.dart';
import '../widgets/login_decorations.dart';
import 'image_selection_page.dart';

class _PaddyFieldCopy {
  final String appBarTitle;
  final String bannerTitle;
  final String bannerSubtitle;
  final String landAreaTitle;
  final String landAreaSubtitle;
  final String areaSizeLabel;
  final String areaSizeHelper;
  final String areaSizeHint;
  final String areaSizeError;
  final String unitLabel;
  final String acresLabel;
  final String laasLabel;
  final String selectedUnitPrefix;
  final String cultivationTitle;
  final String cultivationSubtitle;
  final String varietyLabel;
  final String varietyHint;
  final String varietyError;
  final String riceAgeLabel;
  final String riceAgeHelper;
  final String submitButton;
  final String savingLabel;
  final String savedFieldsTitle;
  final String noSavedFields;
  final String fieldSavedSuccess;
  final String fieldDeletedSuccess;
  final String deleteDialogTitle;
  final String deleteDialogMessage;
  final String cancelLabel;
  final String deleteLabel;
  final String permissionDeniedSave;
  final String permissionDeniedDelete;
  final String profileNotFound;
  final String saveErrorPrefix;
  final String deleteErrorPrefix;
  final String noUserError;
  final String invalidFieldIdError;
  final String Function(String amount) monthsFormat;

  const _PaddyFieldCopy({
    required this.appBarTitle,
    required this.bannerTitle,
    required this.bannerSubtitle,
    required this.landAreaTitle,
    required this.landAreaSubtitle,
    required this.areaSizeLabel,
    required this.areaSizeHelper,
    required this.areaSizeHint,
    required this.areaSizeError,
    required this.unitLabel,
    required this.acresLabel,
    required this.laasLabel,
    required this.selectedUnitPrefix,
    required this.cultivationTitle,
    required this.cultivationSubtitle,
    required this.varietyLabel,
    required this.varietyHint,
    required this.varietyError,
    required this.riceAgeLabel,
    required this.riceAgeHelper,
    required this.submitButton,
    required this.savingLabel,
    required this.savedFieldsTitle,
    required this.noSavedFields,
    required this.fieldSavedSuccess,
    required this.fieldDeletedSuccess,
    required this.deleteDialogTitle,
    required this.deleteDialogMessage,
    required this.cancelLabel,
    required this.deleteLabel,
    required this.permissionDeniedSave,
    required this.permissionDeniedDelete,
    required this.profileNotFound,
    required this.saveErrorPrefix,
    required this.deleteErrorPrefix,
    required this.noUserError,
    required this.invalidFieldIdError,
    required this.monthsFormat,
  });

  String unitDisplayName(String dbValue) {
    if (dbValue == 'ලාස්') return laasLabel;
    return acresLabel;
  }

  static _PaddyFieldCopy forLanguage(AppLanguage language) {
    switch (language) {
      case AppLanguage.sinhala:
        return _PaddyFieldCopy(
          appBarTitle: 'කුඹුරු ඉඩම් විස්තර',
          bannerTitle: 'කුඹුරු ඉඩම එක් කරන්න',
          bannerSubtitle: 'ඔබගේ පවතින ගොවි ගිණුමට තවත් කුඹුරු ඉඩමක් එක් කරන්න',
          landAreaTitle: 'වගා කරන භූමි ප්‍රමාණය',
          landAreaSubtitle: 'ඉඩමේ ප්‍රමාණය ඇතුළත් කර ඒකකය තෝරන්න',
          areaSizeLabel: 'භූමි ප්‍රමාණය',
          areaSizeHelper: '(දශම අගයන්)',
          areaSizeHint: 'උදා. 1.5, 2.5, 3',
          areaSizeError: '0 ට වඩා වැඩි වගා ප්‍රමාණයක් ඇතුළත් කරන්න',
          unitLabel: 'ඒකකය',
          acresLabel: 'අක්කර',
          laasLabel: 'ලාස්',
          selectedUnitPrefix: 'තෝරාගත් ඒකකය',
          cultivationTitle: 'වී වගා තොරතුරු',
          cultivationSubtitle: 'වී ප්‍රභේදය සහ වත්මන් වර්ධන අවධිය',
          varietyLabel: 'වී ප්‍රභේදය',
          varietyHint: 'වී ප්‍රභේදය ඇතුළත් කරන්න',
          varietyError: 'කරුණාකර වී ප්‍රභේදය ඇතුළත් කරන්න',
          riceAgeLabel: 'වී වගාවේ වයස',
          riceAgeHelper: '(මාස වලින්)',
          submitButton: 'ඉදිරිපත් කරන්න',
          savingLabel: 'සුරකිමින් පවතී...',
          savedFieldsTitle: 'සුරකින ලද කුඹුරු ඉඩම්',
          noSavedFields: 'තවමත් කුඹුරු ඉඩම් සුරැක නැත.',
          fieldSavedSuccess: 'කුඹුරු ඉඩම සාර්ථකව සුරකින ලදී',
          fieldDeletedSuccess: 'කුඹුරු ඉඩම සාර්ථකව මකා දමන ලදී',
          deleteDialogTitle: 'කුඹුරු ඉඩම මකන්නද?',
          deleteDialogMessage: 'ඔබට තෝරාගත් කුඹුරු ඉඩම මකා දැමීමට අවශ්‍යද?',
          cancelLabel: 'අවලංගු කරන්න',
          deleteLabel: 'මකන්න',
          permissionDeniedSave:
              'අවසරය ප්‍රතික්ෂේප විය. ඔබට ඔබගේ ගිණුමට පමණක් ඉඩම් සුරැකිය හැක.',
          permissionDeniedDelete:
              'අවසරය ප්‍රතික්ෂේප විය. ඔබට ඔබගේ කුඹුරු ඉඩම් පමණක් මැකිය හැක.',
          profileNotFound:
              'ගොවි පැතිකඩ හමු නොවීය. පළමුව පෞද්ගලික තොරතුරු ලියාපදිංචි කරන්න.',
          saveErrorPrefix: 'කුඹුරු ඉඩම සුරැකීමට නොහැකි විය',
          deleteErrorPrefix: 'කුඹුරු ඉඩම මකා දැමීමට නොහැකි විය',
          noUserError: 'සත්‍යාපිත පරිශීලකයෙකු හමු නොවීය. නැවත පිවිසෙන්න.',
          invalidFieldIdError: 'වලංගු කුඹුරු ඉඩම් හැඳුනුම්පතක් හමු නොවීය.',
          monthsFormat: (amount) => 'මාස $amount',
        );
      case AppLanguage.tamil:
        return _PaddyFieldCopy(
          appBarTitle: 'நெல் வயல் விவரங்கள்',
          bannerTitle: 'நெல் வயலைச் சேர்க்கவும்',
          bannerSubtitle: 'உங்கள் தற்போதைய விவசாயி சுயவிவரத்தில் மற்றொரு நெல் வயலைச் சேர்க்கவும்',
          landAreaTitle: 'பயிரிடப்பட்ட நிலப் பரப்பளவு',
          landAreaSubtitle: 'வயலின் அளவை உள்ளிட்டு அலகைத் தேர்ந்தெடுக்கவும்',
          areaSizeLabel: 'நிலப் பரப்பு',
          areaSizeHelper: '(தசம எண்கள்)',
          areaSizeHint: 'எ.கா. 1.5, 2.5, 3',
          areaSizeError: '0 ஐ விட அதிகமான பரப்பளவை உள்ளிடவும்',
          unitLabel: 'அலகு',
          acresLabel: 'ஏக்கர்',
          laasLabel: 'லாஸ்',
          selectedUnitPrefix: 'தேர்ந்தெடுக்கப்பட்ட அலகு',
          cultivationTitle: 'நெல் சாகுபடி தகவல்கள்',
          cultivationSubtitle: 'பயிர் வகை மற்றும் தற்போதைய வளர்ச்சி நிலை',
          varietyLabel: 'நெல் வகை',
          varietyHint: 'நெல் வகையை உள்ளிடவும்',
          varietyError: 'நெல் வகையை உள்ளிடவும்',
          riceAgeLabel: 'நெல்லின் வயது',
          riceAgeHelper: '(மாதங்களில்)',
          submitButton: 'சமர்ப்பிக்கவும்',
          savingLabel: 'சேமிக்கப்படுகிறது...',
          savedFieldsTitle: 'சேமிக்கப்பட்ட நெல் வயல்கள்',
          noSavedFields: 'இதுவரை நெல் வயல்கள் எதுவும் சேமிக்கப்படவில்லை.',
          fieldSavedSuccess: 'நெல் வயல் வெற்றிகரமாக சேமிக்கப்பட்டது',
          fieldDeletedSuccess: 'நெல் வயல் வெற்றிகரமாக நீக்கப்பட்டது',
          deleteDialogTitle: 'நெல் வயலை நீக்கவா?',
          deleteDialogMessage:
              'தேர்ந்தெடுக்கப்பட்ட இந்த நெல் வயலை நீக்க விரும்புகிறீர்களா?',
          cancelLabel: 'ரத்து செய்',
          deleteLabel: 'நீக்கு',
          permissionDeniedSave: 'அனுமதி மறுக்கப்பட்டது. உங்கள் சொந்த கணக்கில் மட்டுமே சேமிக்க முடியும்.',
          permissionDeniedDelete: 'அனுமதி மறுக்கப்பட்டது. உங்கள் சொந்த வயல்களை மட்டுமே நீக்க முடியும்.',
          profileNotFound: 'விவசாயி சுயவிவரம் கிடைக்கவில்லை. முதலில் தனிப்பட்ட விவரங்களை பதிவு செய்யவும்.',
          saveErrorPrefix: 'நெல் வயலை சேமிக்க முடியவில்லை',
          deleteErrorPrefix: 'நெல் வயலை நீக்க முடியவில்லை',
          noUserError: 'அங்கீகரிக்கப்பட்ட பயனர் இல்லை. மீண்டும் உள்நுழையவும்.',
          invalidFieldIdError: 'சரியான நெல் வயல் அடையாளம் கிடைக்கவில்லை.',
          monthsFormat: (amount) => '$amount மாதங்கள்',
        );
      case AppLanguage.english:
        return _PaddyFieldCopy(
          appBarTitle: 'Paddy Field Details',
          bannerTitle: 'Add Paddy Field',
          bannerSubtitle:
              'Add another rice field to your existing farmer profile',
          landAreaTitle: 'Cultivated Land Area',
          landAreaSubtitle: 'Enter the field size and choose its unit',
          areaSizeLabel: 'Area Size',
          areaSizeHelper: '(Decimals ok)',
          areaSizeHint: 'e.g. 1.5, 2.5, 3',
          areaSizeError: 'Enter a cultivated area greater than 0',
          unitLabel: 'Unit',
          acresLabel: 'Acres',
          laasLabel: 'Laas',
          selectedUnitPrefix: 'Selected unit',
          cultivationTitle: 'Rice Cultivation Information',
          cultivationSubtitle: 'Crop variety and current growth stage',
          varietyLabel: 'Rice Variety',
          varietyHint: 'Enter rice variety',
          varietyError: 'Please enter the rice variety',
          riceAgeLabel: 'Rice Age',
          riceAgeHelper: '(In months)',
          submitButton: 'Submit',
          savingLabel: 'Saving...',
          savedFieldsTitle: 'Saved Paddy Fields',
          noSavedFields: 'No paddy fields saved yet.',
          fieldSavedSuccess: 'Paddy field saved successfully',
          fieldDeletedSuccess: 'Paddy field deleted successfully',
          deleteDialogTitle: 'Delete Paddy Field?',
          deleteDialogMessage:
              'Are you sure you want to delete this saved paddy field?',
          cancelLabel: 'Cancel',
          deleteLabel: 'Delete',
          permissionDeniedSave: 'Permission denied. You can only save fields for your own account.',
          permissionDeniedDelete:
              'Permission denied. You can only delete your own paddy fields.',
          profileNotFound:
              'Farmer profile not found. Register personal details first.',
          saveErrorPrefix: 'Could not save paddy field',
          deleteErrorPrefix: 'Could not delete paddy field',
          noUserError: 'No authenticated user found. Please log in again.',
          invalidFieldIdError: 'Invalid paddy field identifier.',
          monthsFormat: (amount) =>
              amount == '1' ? '1 month' : '$amount months',
        );
    }
  }
}

class PaddyFieldDetailsPage extends StatefulWidget {
  final bool isAddingField;

  const PaddyFieldDetailsPage({super.key, this.isAddingField = false});

  @override
  State<PaddyFieldDetailsPage> createState() => _PaddyFieldDetailsPageState();
}

class _PaddyFieldDetailsPageState extends State<PaddyFieldDetailsPage> {
  // Exact database unit values preserved for Supabase compatibility.
  static const List<String> _areaUnitValues = ['අක්කර', 'ලාස්'];

  // Practical rice growth-stage options (in months). Default: 3.0.
  static const List<double> _riceAgeOptions = [
    0.5,
    1.0,
    1.5,
    2.0,
    2.5,
    3.0,
    3.5,
    4.0,
    4.5,
    5.0,
    5.5,
    6.0,
  ];

  final _formKey = GlobalKey<FormState>();
  final _areaController = TextEditingController();
  final _varietyController = TextEditingController();

  AppLanguage _selectedLanguage = AppLanguage.english;
  String _areaUnit = 'අක්කර';
  double _riceAgeMonths = 3.0;
  bool _isSaving = false;
  bool _submitted = false;
  bool _isLoadingFields = true;
  Object? _deletingFieldId;
  List<Map<String, dynamic>> _savedFields = [];

  _PaddyFieldCopy get _copy => _PaddyFieldCopy.forLanguage(_selectedLanguage);

  @override
  void initState() {
    super.initState();
    _loadSavedFields();
  }

  @override
  void dispose() {
    _areaController.dispose();
    _varietyController.dispose();
    super.dispose();
  }

  void _onLanguageSelected(AppLanguage language) {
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

  Future<void> _loadSavedFields() async {
    try {
      final supabase = Supabase.instance.client;
      final user = supabase.auth.currentUser;
      if (user == null) {
        if (mounted) setState(() => _isLoadingFields = false);
        return;
      }

      final response = await supabase
          .from('farm_fields')
          .select(
            'field_id, cultivated_area, area_unit, rice_variety, rice_age_months',
          )
          .eq('user_id', user.id)
          .order('created_at', ascending: false);

      if (!mounted) return;
      setState(() {
        _savedFields = List<Map<String, dynamic>>.from(response);
        _isLoadingFields = false;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() => _isLoadingFields = false);
    }
  }

  String _formatAmount(dynamic value) {
    final amount = num.tryParse(value?.toString() ?? '');
    if (amount == null) return '0';
    final text = amount.toString();
    return text.endsWith('.0') ? text.substring(0, text.length - 2) : text;
  }

  String _friendlySaveError(Object error) {
    final copy = _copy;
    if (error is PostgrestException) {
      if (error.code == '42501' ||
          error.message.toLowerCase().contains('row-level security')) {
        return copy.permissionDeniedSave;
      }
      return '${copy.saveErrorPrefix}: ${error.message}';
    }

    final message = error.toString();
    if (message.toLowerCase().contains('foreign key')) {
      return copy.profileNotFound;
    }
    return '${copy.saveErrorPrefix}: $message';
  }

  String _friendlyDeleteError(Object error) {
    final copy = _copy;
    if (error is PostgrestException) {
      if (error.code == '42501' ||
          error.message.toLowerCase().contains('row-level security')) {
        return copy.permissionDeniedDelete;
      }
      return '${copy.deleteErrorPrefix}: ${error.message}';
    }
    return '${copy.deleteErrorPrefix}: $error';
  }

  Future<void> _savePaddyField() async {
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

      final profile = await supabase
          .from('farmer_details')
          .select('user_id')
          .eq('user_id', user.id)
          .maybeSingle();

      if (!mounted) return;
      if (profile == null) {
        throw Exception(_copy.profileNotFound);
      }

      await supabase.from('farm_fields').insert({
        'user_id': user.id,
        'cultivated_area': double.parse(_areaController.text.trim()),
        'area_unit': _areaUnit,
        'rice_variety': _varietyController.text.trim(),
        'rice_age_months': _riceAgeMonths,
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
              Expanded(child: Text(_copy.fieldSavedSuccess)),
            ],
          ),
          backgroundColor: AppTheme.primaryGreen,
        ),
      );

      if (widget.isAddingField && Navigator.canPop(context)) {
        Navigator.pop(context);
      } else {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const IdentificationPage()),
        );
      }
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Row(
            children: [
              const Icon(Icons.error_outline, color: Colors.white, size: 20),
              const SizedBox(width: 10),
              Expanded(child: Text(_friendlySaveError(error))),
            ],
          ),
          backgroundColor: AppTheme.errorRed,
        ),
      );
    } finally {
      if (mounted) setState(() => _isSaving = false);
    }
  }

  Future<void> _confirmAndDeleteField(Map<String, dynamic> field) async {
    final copy = _copy;
    final fieldId = field['field_id'];
    if (fieldId == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(copy.invalidFieldIdError),
          backgroundColor: AppTheme.errorRed,
        ),
      );
      return;
    }

    if (_deletingFieldId != null) return;

    final areaText = _formatAmount(field['cultivated_area']);
    final unitText = copy.unitDisplayName(field['area_unit']?.toString() ?? '');
    final varietyText = field['rice_variety']?.toString() ?? '';

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Row(
          children: [
            Container(
              width: 38,
              height: 38,
              decoration: BoxDecoration(
                color: const Color(0xFFFFEBEE),
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Icon(
                Icons.delete_outline_rounded,
                color: Color(0xFFD32F2F),
                size: 22,
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                copy.deleteDialogTitle,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: AppTheme.textPrimary,
                ),
              ),
            ),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              copy.deleteDialogMessage,
              style: const TextStyle(
                fontSize: 14.5,
                color: AppTheme.textSecondary,
                height: 1.4,
              ),
            ),
            const SizedBox(height: 12),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              decoration: BoxDecoration(
                color: AppTheme.softGreenTint,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: AppTheme.borderGreen),
              ),
              child: Text(
                varietyText.isEmpty
                    ? '$areaText $unitText'
                    : '$areaText $unitText • $varietyText',
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: AppTheme.darkGreen,
                ),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: Text(
              copy.cancelLabel,
              style: const TextStyle(
                color: AppTheme.textSecondary,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFD32F2F),
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: Text(copy.deleteLabel),
          ),
        ],
      ),
    );

    if (confirmed != true || !mounted) return;

    setState(() => _deletingFieldId = fieldId);

    try {
      final supabase = Supabase.instance.client;
      final user = supabase.auth.currentUser;
      if (user == null) {
        throw Exception(_copy.noUserError);
      }

      // Scope deletion to both field_id and authenticated user_id.
      await supabase
          .from('farm_fields')
          .delete()
          .eq('field_id', fieldId)
          .eq('user_id', user.id);

      await _loadSavedFields();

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
              Expanded(child: Text(_copy.fieldDeletedSuccess)),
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
              Expanded(child: Text(_friendlyDeleteError(error))),
            ],
          ),
          backgroundColor: AppTheme.errorRed,
        ),
      );
    } finally {
      if (mounted) setState(() => _deletingFieldId = null);
    }
  }

  Widget _buildHeader(double topInset, _PaddyFieldCopy copy) {
    return SizedBox(
      width: double.infinity,
      child: CustomPaint(
        painter: const _PaddyHeaderWavePainter(),
        child: Padding(
          padding: EdgeInsets.fromLTRB(12, topInset + 6, 16, 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Brand row with existing RiceCare logo blended seamlessly.
              Padding(
                padding: const EdgeInsets.only(left: 4),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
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
                    const Text(
                      'RiceCare',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w900,
                        fontStyle: FontStyle.italic,
                        color: AppTheme.darkGreen,
                        letterSpacing: -0.5,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 6),
              // Navigation & language selector row matching reference screenshot.
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  IconButton(
                    icon: const Icon(
                      Icons.arrow_back_rounded,
                      color: AppTheme.darkGreen,
                      size: 24,
                    ),
                    tooltip: MaterialLocalizations.of(context)
                        .backButtonTooltip,
                    onPressed: () {
                      Navigator.maybePop(context);
                    },
                    visualDensity: VisualDensity.compact,
                  ),
                  const SizedBox(width: 2),
                  Expanded(
                    child: Text(
                      copy.appBarTitle,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                        color: AppTheme.darkGreen,
                        letterSpacing: -0.2,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  AppLanguageSelector(
                    selectedLanguage: _selectedLanguage,
                    onSelected: _onLanguageSelected,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBanner(_PaddyFieldCopy copy) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: const LinearGradient(
          colors: [Color(0xFF06561E), Color(0xFF0B6E28), Color(0xFF085C21)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: [
          BoxShadow(
            color: AppTheme.darkGreen.withValues(alpha: 0.2),
            blurRadius: 16,
            offset: const Offset(0, 7),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Left text section (no sprout icon, no badge label).
              Expanded(
                flex: 6,
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(20, 20, 10, 20),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        copy.bannerTitle,
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.w800,
                          color: Colors.white,
                          height: 1.2,
                          letterSpacing: -0.3,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        copy.bannerSubtitle,
                        style: TextStyle(
                          fontSize: 13.5,
                          fontWeight: FontWeight.w400,
                          color: Colors.white.withValues(alpha: 0.92),
                          height: 1.35,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              // Right-side rice field illustration with curved left seam.
              Expanded(
                flex: 5,
                child: ClipPath(
                  clipper: const _BannerCurvedImageClipper(),
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      Image.asset(
                        'assets/images/decorations/paddy_banner.png',
                        fit: BoxFit.cover,
                        alignment: Alignment.center,
                        filterQuality: FilterQuality.high,
                      ),
                      // Subtle edge glow so the curve blends softly with green.
                      Positioned.fill(
                        child: CustomPaint(
                          painter: const _BannerCurvedRimPainter(),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSectionCard({
    required IconData icon,
    required String title,
    required String subtitle,
    required List<Widget> children,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.surfaceWhite,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppTheme.borderGreen),
        boxShadow: [
          BoxShadow(
            color: AppTheme.darkGreen.withValues(alpha: 0.05),
            blurRadius: 14,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: AppTheme.lightGreen,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, size: 22, color: const Color(0xFF157A2E)),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 16.5,
                        fontWeight: FontWeight.w800,
                        color: AppTheme.darkGreen,
                        height: 1.25,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      subtitle,
                      style: const TextStyle(
                        fontSize: 12.5,
                        color: AppTheme.textSecondary,
                        height: 1.3,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          const Divider(height: 1, color: Color(0xFFEDF3EE)),
          const SizedBox(height: 14),
          ...children,
        ],
      ),
    );
  }

  Widget _buildFieldLabel({required String label, String? helperText}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Wrap(
        spacing: 6,
        runSpacing: 2,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w700,
              color: AppTheme.textPrimary,
            ),
          ),
          if (helperText != null)
            Text(
              helperText,
              style: const TextStyle(
                fontSize: 12,
                color: AppTheme.textSecondary,
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildLandAreaCard(_PaddyFieldCopy copy) {
    final selectedUnitText = copy.unitDisplayName(_areaUnit);

    return _buildSectionCard(
      icon: Icons.square_foot_rounded,
      title: copy.landAreaTitle,
      subtitle: copy.landAreaSubtitle,
      children: [
        _buildFieldLabel(
          label: copy.areaSizeLabel,
          helperText: copy.areaSizeHelper,
        ),
        TextFormField(
          controller: _areaController,
          enabled: !_isSaving,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          textInputAction: TextInputAction.next,
          inputFormatters: [
            FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d{0,4}')),
          ],
          decoration: InputDecoration(
            hintText: copy.areaSizeHint,
            prefixIcon: const Icon(
              Icons.landscape_outlined,
              color: AppTheme.primaryGreen,
            ),
          ),
          validator: (value) {
            final area = double.tryParse(value?.trim() ?? '');
            if (area == null || area <= 0) {
              return copy.areaSizeError;
            }
            return null;
          },
        ),
        const SizedBox(height: 14),
        _buildFieldLabel(label: copy.unitLabel),
        DropdownButtonFormField<String>(
          key: ValueKey('unit_${_selectedLanguage.name}'),
          initialValue: _areaUnit,
          isExpanded: true,
          style: const TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w600,
            color: AppTheme.textPrimary,
          ),
          icon: const Icon(
            Icons.keyboard_arrow_down_rounded,
            color: AppTheme.darkGreen,
          ),
          dropdownColor: AppTheme.surfaceWhite,
          decoration: const InputDecoration(
            fillColor: AppTheme.surfaceWhite,
            prefixIcon: Icon(
              Icons.straighten_rounded,
              color: AppTheme.primaryGreen,
            ),
          ),
          items: _areaUnitValues
              .map(
                (unitValue) => DropdownMenuItem<String>(
                  value: unitValue,
                  child: Text(
                    copy.unitDisplayName(unitValue),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              )
              .toList(),
          onChanged: _isSaving
              ? null
              : (value) {
                  if (value != null) {
                    setState(() => _areaUnit = value);
                  }
                },
        ),
        const SizedBox(height: 12),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          decoration: BoxDecoration(
            color: AppTheme.lightGreen,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            children: [
              const Icon(
                Icons.check_circle_outline_rounded,
                size: 18,
                color: Color(0xFF157A2E),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  '${copy.selectedUnitPrefix}: $selectedUnitText',
                  style: const TextStyle(
                    fontSize: 13.5,
                    fontWeight: FontWeight.w700,
                    color: AppTheme.darkGreen,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildCultivationCard(_PaddyFieldCopy copy) {
    return _buildSectionCard(
      icon: Icons.eco_outlined,
      title: copy.cultivationTitle,
      subtitle: copy.cultivationSubtitle,
      children: [
        _buildFieldLabel(label: copy.varietyLabel),
        TextFormField(
          controller: _varietyController,
          enabled: !_isSaving,
          textCapitalization: TextCapitalization.words,
          textInputAction: TextInputAction.done,
          onFieldSubmitted: (_) => _savePaddyField(),
          decoration: InputDecoration(
            hintText: copy.varietyHint,
            prefixIcon: const Icon(
              Icons.grass_rounded,
              color: AppTheme.primaryGreen,
            ),
          ),
          validator: (value) =>
              value == null || value.trim().isEmpty ? copy.varietyError : null,
        ),
        const SizedBox(height: 14),
        _buildFieldLabel(
          label: copy.riceAgeLabel,
          helperText: copy.riceAgeHelper,
        ),
        DropdownButtonFormField<double>(
          key: ValueKey('age_${_selectedLanguage.name}'),
          initialValue: _riceAgeMonths,
          isExpanded: true,
          style: const TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w600,
            color: AppTheme.textPrimary,
          ),
          icon: const Icon(
            Icons.keyboard_arrow_down_rounded,
            color: AppTheme.darkGreen,
          ),
          dropdownColor: AppTheme.surfaceWhite,
          decoration: const InputDecoration(
            fillColor: AppTheme.surfaceWhite,
            prefixIcon: Icon(
              Icons.calendar_today_outlined,
              color: AppTheme.primaryGreen,
            ),
          ),
          items: _riceAgeOptions
              .map(
                (age) => DropdownMenuItem<double>(
                  value: age,
                  child: Text(
                    copy.monthsFormat(_formatAmount(age)),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              )
              .toList(),
          onChanged: _isSaving
              ? null
              : (value) {
                  if (value != null) {
                    setState(() => _riceAgeMonths = value);
                  }
                },
        ),
      ],
    );
  }

  Widget _buildSubmitButton(_PaddyFieldCopy copy) {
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
              : const [Color(0xFF0A6620), Color(0xFF158230), Color(0xFF0A6620)],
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
          onTap: _isSaving ? null : _savePaddyField,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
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
                        Flexible(
                          child: Text(
                            copy.savingLabel,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ],
                    )
                  : Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Flexible(
                          child: Text(
                            copy.submitButton,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.w700,
                              color: Colors.white,
                              letterSpacing: 0.2,
                            ),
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
      ),
    );
  }

  Widget _buildSavedFieldCard(
    Map<String, dynamic> field,
    _PaddyFieldCopy copy,
  ) {
    final areaText = _formatAmount(field['cultivated_area']);
    final ageText = _formatAmount(field['rice_age_months']);
    final unitText = copy.unitDisplayName(field['area_unit']?.toString() ?? '');
    final varietyText = field['rice_variety']?.toString() ?? '';
    final isDeleting = _deletingFieldId == field['field_id'];

    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.fromLTRB(12, 12, 12, 12),
      decoration: BoxDecoration(
        color: AppTheme.surfaceWhite,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppTheme.borderGreen),
        boxShadow: [
          BoxShadow(
            color: AppTheme.darkGreen.withValues(alpha: 0.04),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: AppTheme.lightGreen,
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(
              Icons.landscape_rounded,
              color: Color(0xFF157A2E),
              size: 26,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '$areaText $unitText',
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                    color: AppTheme.darkGreen,
                    height: 1.25,
                  ),
                ),
                const SizedBox(height: 4),
                Wrap(
                  spacing: 8,
                  runSpacing: 4,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(
                          Icons.grass_rounded,
                          size: 14,
                          color: Color(0xFF157A2E),
                        ),
                        const SizedBox(width: 4),
                        Flexible(
                          child: Text(
                            varietyText,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 13,
                              color: AppTheme.textSecondary,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const Text(
                      '•',
                      style: TextStyle(color: AppTheme.textSecondary),
                    ),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(
                          Icons.schedule_rounded,
                          size: 14,
                          color: Color(0xFF157A2E),
                        ),
                        const SizedBox(width: 4),
                        Flexible(
                          child: Text(
                            copy.monthsFormat(ageText),
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 13,
                              color: AppTheme.textSecondary,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Material(
            color: const Color(0xFFFFEEEE),
            borderRadius: BorderRadius.circular(12),
            child: InkWell(
              borderRadius: BorderRadius.circular(12),
              onTap: isDeleting ? null : () => _confirmAndDeleteField(field),
              child: SizedBox(
                width: 42,
                height: 42,
                child: isDeleting
                    ? const Center(
                        child: SizedBox(
                          width: 18,
                          height: 18,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Color(0xFFD32F2F),
                          ),
                        ),
                      )
                    : const Icon(
                        Icons.delete_outline_rounded,
                        color: Color(0xFFD32F2F),
                        size: 22,
                      ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSavedFieldsSection(_PaddyFieldCopy copy) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Flexible(
              child: Text(
                copy.savedFieldsTitle,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 16.5,
                  fontWeight: FontWeight.w800,
                  color: AppTheme.darkGreen,
                ),
              ),
            ),
            const SizedBox(width: 8),
            Container(
              constraints: const BoxConstraints(minWidth: 26, minHeight: 26),
              padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
              decoration: const BoxDecoration(
                color: Color(0xFFD9EFDC),
                shape: BoxShape.circle,
              ),
              alignment: Alignment.center,
              child: Text(
                '${_savedFields.length}',
                style: const TextStyle(
                  fontSize: 12.5,
                  fontWeight: FontWeight.w800,
                  color: AppTheme.darkGreen,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        if (_isLoadingFields)
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 16),
            child: Center(
              child: SizedBox(
                width: 24,
                height: 24,
                child: CircularProgressIndicator(
                  strokeWidth: 2.4,
                  color: AppTheme.primaryGreen,
                ),
              ),
            ),
          )
        else if (_savedFields.isEmpty)
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
            decoration: BoxDecoration(
              color: AppTheme.surfaceWhite,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: AppTheme.borderGreen),
            ),
            child: Text(
              copy.noSavedFields,
              style: const TextStyle(
                fontSize: 13.5,
                color: AppTheme.textSecondary,
              ),
            ),
          )
        else
          ..._savedFields.map((field) => _buildSavedFieldCard(field, copy)),
      ],
    );
  }

  Widget _buildBottomWave(double bottomInset) {
    // bottom_wave.png (820x456) currently has a light checkerboard border around
    // its outer edges; clipping a smooth wave across the lush green foreground
    // removes the border while keeping the golden rice stalks intact.
    return SizedBox(
      width: double.infinity,
      child: Stack(
        alignment: Alignment.bottomCenter,
        children: [
          if (bottomInset > 0)
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              height: bottomInset,
              child: const ColoredBox(color: Color(0xFF0A6620)),
            ),
          Padding(
            padding: EdgeInsets.only(bottom: bottomInset > 0 ? bottomInset : 0),
            child: ClipPath(
              clipper: const _BottomWaveClipper(),
              child: SizedBox(
                height: 92,
                width: double.infinity,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    Transform.scale(
                      scale: 1.12,
                      alignment: Alignment.bottomCenter,
                      child: Image.asset(
                        'assets/images/decorations/bottom_wave.png',
                        fit: BoxFit.cover,
                        alignment: const Alignment(0, 0.72),
                        filterQuality: FilterQuality.high,
                      ),
                    ),
                    // Subtle layered dark-green tint at the bottom edge for polish.
                    const DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          stops: [0.0, 0.55, 1.0],
                          colors: [
                            Color(0x110A6620),
                            Color(0x220A6620),
                            Color(0x66064A17),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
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
                      _buildHeader(mediaPadding.top, copy),
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.fromLTRB(16, 4, 16, 14),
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
                                    _buildBanner(copy),
                                    const SizedBox(height: 16),
                                    _buildLandAreaCard(copy),
                                    const SizedBox(height: 14),
                                    _buildCultivationCard(copy),
                                    const SizedBox(height: 18),
                                    _buildSubmitButton(copy),
                                    const SizedBox(height: 22),
                                    _buildSavedFieldsSection(copy),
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

/// Subtle light-green wave accent in the top-right header area.
class _PaddyHeaderWavePainter extends CustomPainter {
  const _PaddyHeaderWavePainter();

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    final bgPaint = Paint()
      ..shader = const LinearGradient(
        colors: [Color(0xFFF6FBF6), Color(0xFFECF6EC)],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ).createShader(Rect.fromLTWH(0, 0, w, h));
    canvas.drawRect(Rect.fromLTWH(0, 0, w, h), bgPaint);

    final wavePath = Path()
      ..moveTo(w * 0.36, h * 0.56)
      ..quadraticBezierTo(w * 0.62, h * 0.45, w * 0.80, h * 0.14)
      ..quadraticBezierTo(w * 0.90, 0, w, h * 0.04)
      ..lineTo(w, h * 0.52)
      ..quadraticBezierTo(w * 0.72, h * 0.54, w * 0.36, h * 0.56)
      ..close();
    final wavePaint = Paint()
      ..color = const Color(0xFF9CD98B).withValues(alpha: 0.44);
    canvas.drawPath(wavePath, wavePaint);

    final lightWavePath = Path()
      ..moveTo(w * 0.56, h * 0.54)
      ..quadraticBezierTo(w * 0.78, h * 0.42, w, h * 0.22)
      ..lineTo(w, h * 0.54)
      ..close();
    final lightWavePaint = Paint()
      ..color = const Color(0xFFC2EBB6).withValues(alpha: 0.45);
    canvas.drawPath(lightWavePath, lightWavePaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

/// Smooth curved left edge for the paddy field banner illustration.
class _BannerCurvedImageClipper extends CustomClipper<Path> {
  const _BannerCurvedImageClipper();

  @override
  Path getClip(Size size) {
    final w = size.width;
    final h = size.height;
    return Path()
      ..moveTo(w * 0.24, 0)
      ..quadraticBezierTo(-w * 0.06, h * 0.50, w * 0.08, h)
      ..lineTo(w, h)
      ..lineTo(w, 0)
      ..close();
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) => false;
}

/// Subtle bright-green rim accent tracing the curved seam inside the banner.
class _BannerCurvedRimPainter extends CustomPainter {
  const _BannerCurvedRimPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final rimPath = Path()
      ..moveTo(w * 0.24, 0)
      ..quadraticBezierTo(-w * 0.06, h * 0.50, w * 0.08, h);
    final rimPaint = Paint()
      ..color = const Color(0xFF7BE046).withValues(alpha: 0.55)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3.0;
    canvas.drawPath(rimPath, rimPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

/// Smooth wave clip across the top edge of the bottom decorative image.
class _BottomWaveClipper extends CustomClipper<Path> {
  const _BottomWaveClipper();

  @override
  Path getClip(Size size) {
    final w = size.width;
    final h = size.height;
    return Path()
      ..moveTo(0, h * 0.28)
      ..cubicTo(w * 0.25, h * 0.02, w * 0.52, h * 0.44, w * 0.78, h * 0.16)
      ..cubicTo(w * 0.88, h * 0.06, w * 0.95, h * 0.12, w, h * 0.22)
      ..lineTo(w, h)
      ..lineTo(0, h)
      ..close();
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) => false;
}

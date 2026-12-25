import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../theme/app_theme.dart';
import '../widgets/registration_widgets.dart';
import 'paddy_field_details_page.dart';

class FarmerDetailsPage extends StatefulWidget {
  const FarmerDetailsPage({super.key});

  @override
  State<FarmerDetailsPage> createState() => _FarmerDetailsPageState();
}

class _FarmerDetailsPageState extends State<FarmerDetailsPage> {
  final _formKey = GlobalKey<FormState>();
  final _nicController = TextEditingController();
  final _nameController = TextEditingController();
  final _ageController = TextEditingController();
  bool _isSaving = false;
  bool _submitted = false;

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
    if (error is PostgrestException) {
      if (error.code == '23505' ||
          error.message.toLowerCase().contains('duplicate') ||
          error.message.toLowerCase().contains('unique')) {
        return 'This NIC number is already registered.';
      }
      if (error.code == '42501' ||
          error.message.toLowerCase().contains('row-level security')) {
        return 'Permission denied. You can only save your own farmer details.';
      }
      return 'Could not save farmer details: ${error.message}';
    }

    final message = error.toString();
    if (message.toLowerCase().contains('duplicate') ||
        message.toLowerCase().contains('23505')) {
      return 'This NIC number is already registered.';
    }
    return 'Could not save farmer details: $message';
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
        throw Exception('No authenticated user found. Please log in again.');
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
        const SnackBar(
          content: Row(
            children: [
              Icon(Icons.check_circle_outline, color: Colors.white, size: 20),
              SizedBox(width: 10),
              Expanded(child: Text('Farmer details saved successfully')),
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

  @override
  Widget build(BuildContext context) {
    final bottomPadding = MediaQuery.viewPaddingOf(context).bottom;

    return Scaffold(
      appBar: AppBar(
        title: const Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.eco_rounded, color: AppTheme.primaryGreen, size: 22),
            SizedBox(width: 8),
            Text('RiceCare'),
          ],
        ),
      ),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
              padding: EdgeInsets.fromLTRB(20, 8, 20, 28 + bottomPadding),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 520),
                  child: Form(
                    key: _formKey,
                    autovalidateMode: _submitted
                        ? AutovalidateMode.onUserInteraction
                        : AutovalidateMode.disabled,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        const RegistrationStepIndicator(
                          currentStep: 1,
                          totalSteps: 2,
                          stepLabel: 'Personal Details',
                        ),
                        const SizedBox(height: 16),
                        const RiceHeaderBanner(
                          title: 'Farmer Registration',
                          subtitle: "Let's get to know you better",
                          icon: Icons.agriculture_rounded,
                        ),
                        const SizedBox(height: 20),
                        FormSectionCard(
                          title: 'Personal Information',
                          subtitle: 'Enter your details as on your NIC card',
                          icon: Icons.person_outline_rounded,
                          children: [
                            const FormFieldLabel(
                              label: 'NIC Number',
                              helperText: 'Old or New format',
                            ),
                            TextFormField(
                              controller: _nicController,
                              enabled: !_isSaving,
                              textCapitalization: TextCapitalization.characters,
                              textInputAction: TextInputAction.next,
                              inputFormatters: [
                                FilteringTextInputFormatter.allow(
                                  RegExp(r'[0-9vVxX]'),
                                ),
                                LengthLimitingTextInputFormatter(12),
                              ],
                              decoration: const InputDecoration(
                                hintText: 'e.g. 123456789V or 200012345678',
                                prefixIcon: Icon(
                                  Icons.badge_outlined,
                                  color: AppTheme.primaryGreen,
                                ),
                              ),
                              validator: (value) {
                                final nic = value?.trim() ?? '';
                                if (nic.isEmpty) {
                                  return 'Please enter your NIC number';
                                }
                                if (!_isValidSriLankanNic(nic)) {
                                  return 'Enter a valid Sri Lankan NIC number';
                                }
                                return null;
                              },
                            ),
                            const SizedBox(height: 18),
                            const FormFieldLabel(label: 'Farmer Name'),
                            TextFormField(
                              controller: _nameController,
                              enabled: !_isSaving,
                              textCapitalization: TextCapitalization.words,
                              textInputAction: TextInputAction.next,
                              autofillHints: const [AutofillHints.name],
                              decoration: const InputDecoration(
                                hintText: 'Enter your full name',
                                prefixIcon: Icon(
                                  Icons.person_outline_rounded,
                                  color: AppTheme.primaryGreen,
                                ),
                              ),
                              validator: (value) =>
                                  value == null || value.trim().isEmpty
                                  ? 'Please enter the farmer name'
                                  : null,
                            ),
                            const SizedBox(height: 18),
                            const FormFieldLabel(
                              label: 'Farmer Age',
                              helperText: 'Years',
                            ),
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
                              decoration: const InputDecoration(
                                hintText: 'Enter your age',
                                prefixIcon: Icon(
                                  Icons.calendar_today_outlined,
                                  color: AppTheme.primaryGreen,
                                ),
                              ),
                              validator: (value) {
                                final age = int.tryParse(value?.trim() ?? '');
                                if (age == null || age < 1 || age > 120) {
                                  return 'Enter an age between 1 and 120';
                                }
                                return null;
                              },
                            ),
                          ],
                        ),
                        const SizedBox(height: 14),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 12,
                          ),
                          decoration: BoxDecoration(
                            color: AppTheme.softGreenTint,
                            borderRadius: BorderRadius.circular(14),
                            border: Border.all(
                              color: AppTheme.borderGreen.withValues(
                                alpha: 0.9,
                              ),
                            ),
                          ),
                          child: const Row(
                            children: [
                              Icon(
                                Icons.verified_user_outlined,
                                size: 19,
                                color: AppTheme.primaryGreen,
                              ),
                              SizedBox(width: 10),
                              Expanded(
                                child: Text(
                                  'Your personal details are securely saved to your RiceCare account.',
                                  style: TextStyle(
                                    fontSize: 12.5,
                                    color: AppTheme.textSecondary,
                                    height: 1.35,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 24),
                        SizedBox(
                          width: double.infinity,
                          height: 54,
                          child: ElevatedButton(
                            onPressed: _isSaving ? null : _saveFarmerDetails,
                            child: _isSaving
                                ? const Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      SizedBox(
                                        width: 20,
                                        height: 20,
                                        child: CircularProgressIndicator(
                                          strokeWidth: 2.2,
                                          color: Colors.white,
                                        ),
                                      ),
                                      SizedBox(width: 12),
                                      Text('Saving...'),
                                    ],
                                  )
                                : const Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Text('Continue'),
                                      SizedBox(width: 8),
                                      Icon(
                                        Icons.arrow_forward_rounded,
                                        size: 20,
                                      ),
                                    ],
                                  ),
                          ),
                        ),
                      ],
                    ),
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

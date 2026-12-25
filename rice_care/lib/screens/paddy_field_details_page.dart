import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../theme/app_theme.dart';
import '../widgets/registration_widgets.dart';
import 'image_selection_page.dart';

class PaddyFieldDetailsPage extends StatefulWidget {
  final bool isAddingField;

  const PaddyFieldDetailsPage({super.key, this.isAddingField = false});

  @override
  State<PaddyFieldDetailsPage> createState() => _PaddyFieldDetailsPageState();
}

class _PaddyFieldDetailsPageState extends State<PaddyFieldDetailsPage> {
  static const List<Map<String, String>> _areaUnits = [
    {'value': 'අක්කර', 'label': 'අක්කර (Acres)'},
    {'value': 'ලාස්', 'label': 'ලාස් (Laas)'},
  ];

  final _formKey = GlobalKey<FormState>();
  final _areaController = TextEditingController();
  final _varietyController = TextEditingController();
  final _riceAgeController = TextEditingController(text: '3');

  String _areaUnit = 'අක්කර';
  bool _isSaving = false;
  bool _submitted = false;
  List<Map<String, dynamic>> _savedFields = [];
  bool _isLoadingFields = true;

  @override
  void initState() {
    super.initState();
    _areaController.addListener(_onAreaChanged);
    _loadSavedFields();
  }

  @override
  void dispose() {
    _areaController.removeListener(_onAreaChanged);
    _areaController.dispose();
    _varietyController.dispose();
    _riceAgeController.dispose();
    super.dispose();
  }

  void _onAreaChanged() {
    setState(() {});
  }

  String _selectedUnitLabel() {
    final match = _areaUnits.firstWhere(
      (unit) => unit['value'] == _areaUnit,
      orElse: () => _areaUnits.first,
    );
    return match['label']!;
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

  String _friendlyDatabaseError(Object error) {
    if (error is PostgrestException) {
      if (error.code == '42501' ||
          error.message.toLowerCase().contains('row-level security')) {
        return 'Permission denied. You can only save fields for your own account.';
      }
      return 'Could not save paddy field: ${error.message}';
    }

    final message = error.toString();
    if (message.toLowerCase().contains('foreign key')) {
      return 'Farmer profile not found. Register personal details first.';
    }
    return 'Could not save paddy field: $message';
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
        throw Exception('No authenticated user found. Please log in again.');
      }

      final profile = await supabase
          .from('farmer_details')
          .select('user_id')
          .eq('user_id', user.id)
          .maybeSingle();

      if (!mounted) return;
      if (profile == null) {
        throw Exception('Farmer profile not found.');
      }

      await supabase.from('farm_fields').insert({
        'user_id': user.id,
        'cultivated_area': double.parse(_areaController.text.trim()),
        'area_unit': _areaUnit,
        'rice_variety': _varietyController.text.trim(),
        'rice_age_months': double.parse(_riceAgeController.text.trim()),
      });

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Row(
            children: [
              Icon(Icons.check_circle_outline, color: Colors.white, size: 20),
              SizedBox(width: 10),
              Expanded(child: Text('Paddy field saved successfully')),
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

  Widget _buildAreaAmountField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const FormFieldLabel(label: 'Area Size', helperText: 'Decimals ok'),
        TextFormField(
          controller: _areaController,
          enabled: !_isSaving,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          textInputAction: TextInputAction.next,
          inputFormatters: [
            FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d{0,4}')),
          ],
          decoration: const InputDecoration(
            hintText: 'e.g. 1.5, 2.5, 3',
            prefixIcon: Icon(
              Icons.landscape_outlined,
              color: AppTheme.primaryGreen,
            ),
          ),
          validator: (value) {
            final area = double.tryParse(value?.trim() ?? '');
            if (area == null || area <= 0) {
              return 'Enter a cultivated area greater than 0';
            }
            return null;
          },
        ),
      ],
    );
  }

  Widget _buildAreaUnitDropdown() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const FormFieldLabel(label: 'Unit'),
        DropdownButtonFormField<String>(
          initialValue: _areaUnit,
          isExpanded: true,
          style: const TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w500,
            color: AppTheme.textPrimary,
            height: 1.4,
          ),
          icon: const Icon(
            Icons.keyboard_arrow_down_rounded,
            color: AppTheme.darkGreen,
          ),
          dropdownColor: AppTheme.surfaceWhite,
          decoration: const InputDecoration(
            fillColor: AppTheme.softGreenTint,
            prefixIcon: Icon(
              Icons.straighten_rounded,
              color: AppTheme.primaryGreen,
            ),
          ),
          items: _areaUnits
              .map(
                (unit) => DropdownMenuItem<String>(
                  value: unit['value'],
                  child: Text(
                    unit['label']!,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w500,
                      color: AppTheme.textPrimary,
                      height: 1.4,
                    ),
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
      ],
    );
  }

  Widget _buildSavedFieldCard(Map<String, dynamic> field) {
    final areaText = _formatAmount(field['cultivated_area']);
    final ageText = _formatAmount(field['rice_age_months']);
    final unitText = field['area_unit']?.toString() ?? '';
    final varietyText = field['rice_variety']?.toString() ?? '';

    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppTheme.surfaceWhite,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppTheme.borderGreen),
        boxShadow: [
          BoxShadow(
            color: AppTheme.darkGreen.withValues(alpha: 0.03),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: AppTheme.lightGreen,
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(
              Icons.terrain_rounded,
              color: AppTheme.primaryGreen,
              size: 24,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '$areaText $unitText',
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: AppTheme.darkGreen,
                    height: 1.35,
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
                          color: AppTheme.textSecondary,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          varietyText,
                          style: const TextStyle(
                            fontSize: 13,
                            color: AppTheme.textSecondary,
                            fontWeight: FontWeight.w500,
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
                          color: AppTheme.textSecondary,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          '$ageText months',
                          style: const TextStyle(
                            fontSize: 13,
                            color: AppTheme.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ],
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
    final bottomPadding = MediaQuery.viewPaddingOf(context).bottom;
    final parsedArea = double.tryParse(_areaController.text.trim());
    final hasValidAreaPreview = parsedArea != null && parsedArea > 0;
    final textScale = MediaQuery.textScalerOf(context).scale(14);

    final pageTitle = widget.isAddingField
        ? 'Add New Paddy Field'
        : 'Paddy Field Details';
    final pageSubtitle = widget.isAddingField
        ? 'Add another rice field to your existing farmer profile'
        : 'Tell us about your rice cultivation';

    return Scaffold(
      appBar: AppBar(
        title: widget.isAddingField
            ? const Text('Add New Paddy Field')
            : const Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.eco_rounded,
                    color: AppTheme.primaryGreen,
                    size: 22,
                  ),
                  SizedBox(width: 8),
                  Text('RiceCare'),
                ],
              ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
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
                    if (!widget.isAddingField) ...[
                      const RegistrationStepIndicator(
                        currentStep: 2,
                        totalSteps: 2,
                        stepLabel: 'Field Details',
                      ),
                      const SizedBox(height: 16),
                    ],
                    RiceHeaderBanner(
                      title: pageTitle,
                      subtitle: pageSubtitle,
                      icon: Icons.grass_rounded,
                      badgeText: widget.isAddingField
                          ? 'Existing Farmer Profile'
                          : null,
                      showTerraceIllustration: true,
                    ),
                    const SizedBox(height: 20),
                    FormSectionCard(
                      title: 'Cultivated Land Area',
                      subtitle: 'Enter the field size and choose its unit',
                      icon: Icons.square_foot_rounded,
                      trailing: hasValidAreaPreview
                          ? Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 5,
                              ),
                              decoration: BoxDecoration(
                                color: AppTheme.lightGreen,
                                borderRadius: BorderRadius.circular(20),
                                border: Border.all(
                                  color: const Color(0xFFB7DDBD),
                                ),
                              ),
                              child: Text(
                                '${_formatAmount(parsedArea)} $_areaUnit',
                                style: const TextStyle(
                                  fontSize: 12.5,
                                  fontWeight: FontWeight.w700,
                                  color: AppTheme.darkGreen,
                                  height: 1.3,
                                ),
                              ),
                            )
                          : null,
                      children: [
                        LayoutBuilder(
                          builder: (context, constraints) {
                            final useRow =
                                constraints.maxWidth >= 460 && textScale <= 17;
                            if (useRow) {
                              return Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Expanded(
                                    flex: 5,
                                    child: _buildAreaAmountField(),
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    flex: 6,
                                    child: _buildAreaUnitDropdown(),
                                  ),
                                ],
                              );
                            }
                            return Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                _buildAreaAmountField(),
                                const SizedBox(height: 16),
                                _buildAreaUnitDropdown(),
                              ],
                            );
                          },
                        ),
                        const SizedBox(height: 12),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 9,
                          ),
                          decoration: BoxDecoration(
                            color: AppTheme.softGreenTint,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Row(
                            children: [
                              const Icon(
                                Icons.check_circle_outline_rounded,
                                size: 17,
                                color: AppTheme.primaryGreen,
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  'Selected unit: ${_selectedUnitLabel()}',
                                  style: const TextStyle(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w600,
                                    color: AppTheme.darkGreen,
                                    height: 1.35,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    FormSectionCard(
                      title: 'Rice Cultivation Information',
                      subtitle: 'Crop variety and current growth stage',
                      icon: Icons.spa_outlined,
                      children: [
                        const FormFieldLabel(label: 'Rice Variety'),
                        TextFormField(
                          controller: _varietyController,
                          enabled: !_isSaving,
                          textCapitalization: TextCapitalization.words,
                          textInputAction: TextInputAction.next,
                          decoration: const InputDecoration(
                            hintText: 'Enter rice variety',
                            prefixIcon: Icon(
                              Icons.grass_rounded,
                              color: AppTheme.primaryGreen,
                            ),
                          ),
                          validator: (value) =>
                              value == null || value.trim().isEmpty
                              ? 'Please enter the rice variety'
                              : null,
                        ),
                        const SizedBox(height: 18),
                        const FormFieldLabel(
                          label: 'Rice Age',
                          helperText: 'In months',
                        ),
                        TextFormField(
                          controller: _riceAgeController,
                          enabled: !_isSaving,
                          keyboardType: const TextInputType.numberWithOptions(
                            decimal: true,
                          ),
                          textInputAction: TextInputAction.done,
                          inputFormatters: [
                            FilteringTextInputFormatter.allow(
                              RegExp(r'^\d*\.?\d{0,2}'),
                            ),
                          ],
                          onFieldSubmitted: (_) => _savePaddyField(),
                          decoration: InputDecoration(
                            hintText: 'e.g. 3, 3.5, 4',
                            prefixIcon: const Icon(
                              Icons.schedule_rounded,
                              color: AppTheme.primaryGreen,
                            ),
                            suffixIcon: Padding(
                              padding: const EdgeInsets.only(right: 10),
                              child: Center(
                                widthFactor: 1,
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 10,
                                    vertical: 5,
                                  ),
                                  decoration: BoxDecoration(
                                    color: AppTheme.lightGreen,
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: const Text(
                                    'months',
                                    style: TextStyle(
                                      fontSize: 12.5,
                                      fontWeight: FontWeight.w600,
                                      color: AppTheme.darkGreen,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                          validator: (value) {
                            final age = double.tryParse(value?.trim() ?? '');
                            if (age == null || age <= 0) {
                              return 'Enter a rice age greater than 0';
                            }
                            return null;
                          },
                        ),
                      ],
                    ),
                    const SizedBox(height: 24),
                    SizedBox(
                      width: double.infinity,
                      height: 54,
                      child: ElevatedButton(
                        onPressed: _isSaving ? null : _savePaddyField,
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
                                  Icon(Icons.save_outlined, size: 20),
                                  SizedBox(width: 8),
                                  Text('Save Field Details'),
                                ],
                              ),
                      ),
                    ),
                    if (_isLoadingFields) ...[
                      const SizedBox(height: 20),
                      const Center(
                        child: SizedBox(
                          width: 24,
                          height: 24,
                          child: CircularProgressIndicator(
                            strokeWidth: 2.4,
                            color: AppTheme.primaryGreen,
                          ),
                        ),
                      ),
                    ] else if (_savedFields.isNotEmpty) ...[
                      const SizedBox(height: 28),
                      Row(
                        children: [
                          const Text(
                            'Saved Paddy Fields',
                            style: TextStyle(
                              fontSize: 16.5,
                              fontWeight: FontWeight.w700,
                              color: AppTheme.darkGreen,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 2,
                            ),
                            decoration: BoxDecoration(
                              color: AppTheme.lightGreen,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text(
                              '${_savedFields.length}',
                              style: const TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w700,
                                color: AppTheme.darkGreen,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      ..._savedFields.map(_buildSavedFieldCard),
                    ],
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'image_selection_page.dart';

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
  final _areaController = TextEditingController();
  final _varietyController = TextEditingController();

  String _areaUnit = 'Acre';
  double _riceAgeMonths = 3;
  bool _isSaving = false;

  @override
  void dispose() {
    _nicController.dispose();
    _nameController.dispose();
    _ageController.dispose();
    _areaController.dispose();
    _varietyController.dispose();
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
    if (!_formKey.currentState!.validate()) return;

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
          MaterialPageRoute(builder: (_) => const IdentificationPage()),
        );
        return;
      }

      await supabase.from('farmer_details').insert({
        'user_id': user.id,
        'nic_number': _nicController.text.trim().toUpperCase(),
        'farmer_name': _nameController.text.trim(),
        'farmer_age': int.parse(_ageController.text.trim()),
        'cultivated_area': double.parse(_areaController.text.trim()),
        'area_unit': _areaUnit,
        'rice_variety': _varietyController.text.trim(),
        'rice_age_months': _riceAgeMonths,
      });

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Farmer details saved successfully'),
          backgroundColor: Color(0xFF218838),
        ),
      );

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const IdentificationPage()),
      );
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(_friendlyDatabaseError(error)),
          backgroundColor: Colors.red,
        ),
      );
    } finally {
      if (mounted) setState(() => _isSaving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Farmer Details')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(22),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Icon(Icons.person_pin, size: 65, color: Color(0xFF218838)),
              const SizedBox(height: 15),
              const Text(
                'Personal Information',
                style: TextStyle(fontSize: 23, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 25),

              const Text('NIC Number'),
              const SizedBox(height: 8),
              TextFormField(
                controller: _nicController,
                textCapitalization: TextCapitalization.characters,
                decoration: const InputDecoration(
                  hintText: 'Old: 123456789V or New: 200012345678',
                  prefixIcon: Icon(Icons.badge_outlined),
                ),
                validator: (value) {
                  final nic = value?.trim() ?? '';
                  if (nic.isEmpty) return 'Please enter your NIC number';
                  if (!_isValidSriLankanNic(nic)) {
                    return 'Enter a valid Sri Lankan NIC number';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 18),
              const Text('Farmer Name'),
              const SizedBox(height: 8),
              TextFormField(
                controller: _nameController,
                textCapitalization: TextCapitalization.words,
                decoration: const InputDecoration(
                  hintText: 'Enter farmer name',
                  prefixIcon: Icon(Icons.person),
                ),
                validator: (value) => value == null || value.trim().isEmpty
                    ? 'Please enter the farmer name'
                    : null,
              ),

              const SizedBox(height: 18),
              const Text('Farmer Age'),
              const SizedBox(height: 8),
              TextFormField(
                controller: _ageController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  hintText: 'Enter age',
                  prefixIcon: Icon(Icons.calendar_today),
                ),
                validator: (value) {
                  final age = int.tryParse(value?.trim() ?? '');
                  if (age == null || age < 1 || age > 120) {
                    return 'Enter an age between 1 and 120';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 18),
              const Text('Cultivated Area'),
              const SizedBox(height: 8),
              TextFormField(
                controller: _areaController,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                decoration: const InputDecoration(
                  hintText: 'Enter cultivated area',
                  prefixIcon: Icon(Icons.square_foot),
                ),
                validator: (value) {
                  final area = double.tryParse(value?.trim() ?? '');
                  if (area == null || area <= 0) {
                    return 'Enter a cultivated area greater than 0';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 18),
              const Text('Area Unit'),
              const SizedBox(height: 8),
              DropdownButtonFormField<String>(
                initialValue: _areaUnit,
                decoration: const InputDecoration(
                  prefixIcon: Icon(Icons.straighten),
                ),
                items: const [
                  DropdownMenuItem(value: 'Acre', child: Text('Acre')),
                  DropdownMenuItem(value: 'Perch', child: Text('Perch')),
                ],
                onChanged: _isSaving
                    ? null
                    : (value) {
                        if (value != null) {
                          setState(() => _areaUnit = value);
                        }
                      },
              ),

              const SizedBox(height: 18),
              const Text('Rice Variety'),
              const SizedBox(height: 8),
              TextFormField(
                controller: _varietyController,
                textCapitalization: TextCapitalization.words,
                decoration: const InputDecoration(
                  hintText: 'Enter rice variety',
                  prefixIcon: Icon(Icons.grass),
                ),
                validator: (value) => value == null || value.trim().isEmpty
                    ? 'Please enter the rice variety'
                    : null,
              ),

              const SizedBox(height: 18),
              const Text('Rice Age'),
              const SizedBox(height: 8),
              DropdownButtonFormField<double>(
                initialValue: _riceAgeMonths,
                decoration: const InputDecoration(
                  prefixIcon: Icon(Icons.schedule),
                ),
                items: const [
                  DropdownMenuItem(value: 3, child: Text('3 Months')),
                  DropdownMenuItem(value: 3.5, child: Text('3.5 Months')),
                  DropdownMenuItem(value: 5, child: Text('5 Months')),
                ],
                onChanged: _isSaving
                    ? null
                    : (value) {
                        if (value != null) {
                          setState(() => _riceAgeMonths = value);
                        }
                      },
              ),

              const SizedBox(height: 30),
              SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton(
                  onPressed: _isSaving ? null : _saveFarmerDetails,
                  child: _isSaving
                      ? const SizedBox(
                          width: 22,
                          height: 22,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Colors.white,
                          ),
                        )
                      : const Text('Save & Continue'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

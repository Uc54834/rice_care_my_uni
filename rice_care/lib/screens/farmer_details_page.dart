
import 'package:flutter/material.dart';
import 'image_selection_page.dart';

class FarmerDetailsPage extends StatefulWidget {
  const FarmerDetailsPage({super.key});

  @override
  State<FarmerDetailsPage> createState() =>
      _FarmerDetailsPageState();
}

class _FarmerDetailsPageState
    extends State<FarmerDetailsPage> {

  final _formKey = GlobalKey<FormState>();
  final nameController = TextEditingController();
  final ageController = TextEditingController();
  final addressController = TextEditingController();

  String language = 'English';

  @override
  void dispose() {
    nameController.dispose();
    ageController.dispose();
    addressController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Farmer Details'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(22),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

            const Icon(
              Icons.person_pin,
              size: 65,
              color: Color(0xFF218838),
            ),

            const SizedBox(height: 15),

            const Text(
              'Personal Information',
              style: TextStyle(
                fontSize: 23,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 25),

            const Text('Full Name'),
            const SizedBox(height: 8),

            TextFormField(
              controller: nameController,
              decoration: const InputDecoration(
                hintText: 'Enter your name',
                prefixIcon: Icon(Icons.person),
              ),
              validator: (value) => value == null || value.trim().isEmpty
                  ? 'Please enter your name'
                  : null,
            ),

            const SizedBox(height: 18),

            const Text('Age'),
            const SizedBox(height: 8),

            TextFormField(
              controller: ageController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                hintText: 'Enter your age',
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

            const Text('Address'),
            const SizedBox(height: 8),

            TextFormField(
              controller: addressController,
              maxLines: 2,
              decoration: const InputDecoration(
                hintText: 'Enter your address',
                prefixIcon: Icon(Icons.location_on),
              ),
              validator: (value) => value == null || value.trim().isEmpty
                  ? 'Please enter your address'
                  : null,
            ),

            const SizedBox(height: 18),

            const Text('Preferred Language'),
            const SizedBox(height: 8),

            DropdownButtonFormField<String>(
              initialValue: language,
              decoration: const InputDecoration(
                prefixIcon: Icon(Icons.language),
              ),
              items: ['English', 'සිංහල', 'தமிழ்']
                  .map((item) => DropdownMenuItem(
                        value: item,
                        child: Text(item),
                      ))
                  .toList(),
              onChanged: (value) {
                if (value != null) {
                  setState(() {
                    language = value;
                  });
                }
              },
            ),

            const SizedBox(height: 30),

            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton(
                onPressed: () {
                  if (!_formKey.currentState!.validate()) {
                    return;
                  }

                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const IdentificationPage(),
                    ),
                  );
                },
                child: const Text('Continue'),
              ),
            ),
            ],
          ),
        ),
      ),
    );
  }
}

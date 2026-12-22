
import 'package:flutter/material.dart';

class DiseaseInfoPage extends StatelessWidget {
  final String disease;

  const DiseaseInfoPage({
    super.key,
    required this.disease,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Disease Information'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(22),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            const Icon(
              Icons.medical_information,
              size: 60,
              color: Color(0xFF218838),
            ),

            const SizedBox(height: 15),

            Text(
              disease,
              style: const TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.bold,
                color: Color(0xFF14532D),
              ),
            ),

            const SizedBox(height: 25),

            _infoSection(
              'Disease Description',
              'Detailed information about the identified rice disease will appear here.',
              Icons.info_outline,
            ),

            _infoSection(
              'Symptoms',
              'Symptoms of the identified disease will appear here.',
              Icons.warning_amber,
            ),

            _infoSection(
              'Causes',
              'Causes of the disease will appear here.',
              Icons.biotech,
            ),

            _infoSection(
              'Treatment and Management',
              'Recommended treatment and management methods will appear here.',
              Icons.healing,
            ),

            _infoSection(
              'Prevention',
              'Disease prevention methods will appear here.',
              Icons.shield_outlined,
            ),

            const SizedBox(height: 20),

            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                icon: const Icon(Icons.arrow_back),
                label: const Text('Back to Results'),
                onPressed: () {
                  Navigator.pop(context);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _infoSection(
    String title,
    String description,
    IconData icon,
  ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: const Color(0xFFDCE8DE),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: const Color(0xFF218838)),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 12),

          Text(description),
        ],
      ),
    );
  }
}

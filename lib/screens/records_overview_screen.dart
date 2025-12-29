import 'package:flutter/material.dart';

class RecordsOverviewScreen extends StatelessWidget {
  const RecordsOverviewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Health Records Guide'),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            const Text(
              'Essential Health Records',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Text(
              'Important documents and information to maintain for your child\'s health',
              style: TextStyle(color: Colors.grey[600]),
            ),
            const SizedBox(height: 30),

            // Types of Records
            _buildRecordCard('Vaccination Records', Icons.medical_services, [
              'Vaccine dates and types',
              'Batch numbers',
              'Healthcare provider details',
              'Next due dates',
            ]),
            _buildRecordCard('Growth Charts', Icons.show_chart, [
              'Weight measurements',
              'Height/length records',
              'Head circumference',
              'BMI calculations',
            ]),
            _buildRecordCard('Medical History', Icons.history, [
              'Illnesses and infections',
              'Hospitalizations',
              'Surgeries or procedures',
              'Chronic conditions',
            ]),
            _buildRecordCard('Medication Log', Icons.medication, [
              'Prescription medications',
              'Dosage and frequency',
              'Start and end dates',
              'Side effects observed',
            ]),
            _buildRecordCard('Allergy Information', Icons.warning, [
              'Known allergens',
              'Reaction severity',
              'Emergency medications',
              'Treatment plans',
            ]),
            _buildRecordCard('Doctor Visits', Icons.medical_information, [
              'Visit dates and reasons',
              'Diagnoses made',
              'Treatments prescribed',
              'Follow-up instructions',
            ]),
            _buildRecordCard('Test Results', Icons.assignment, [
              'Blood test results',
              'Imaging reports',
              'Lab work',
              'Specialist consultations',
            ]),
            _buildRecordCard('Development Milestones', Icons.psychology, [
              'Motor skills development',
              'Speech and language',
              'Social interactions',
              'Cognitive abilities',
            ]),

            // Importance Section
            const SizedBox(height: 30),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.purple[50],
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Why Maintain Health Records:',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '• Quick access during emergencies\n'
                    '• Better coordination between doctors\n'
                    '• Track progress over time\n'
                    '• School and travel requirements\n'
                    '• Insurance and legal documentation',
                    style: TextStyle(color: Colors.grey[700]),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRecordCard(String title, IconData icon, List<String> items) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey[300]!),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: Colors.blue, size: 24),
              const SizedBox(width: 12),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Column(
            children: items
                .map(
                  (item) => Padding(
                    padding: const EdgeInsets.symmetric(vertical: 4),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Icon(Icons.check, size: 16, color: Colors.green),
                        const SizedBox(width: 8),
                        Expanded(child: Text(item)),
                      ],
                    ),
                  ),
                )
                .toList(),
          ),
        ],
      ),
    );
  }
}

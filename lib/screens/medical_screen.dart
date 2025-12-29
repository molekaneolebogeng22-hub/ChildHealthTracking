import 'package:flutter/material.dart';

class MedicalHistoryScreen extends StatelessWidget {
  final Map<String, dynamic> childData;

  const MedicalHistoryScreen({super.key, required this.childData});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.blue, size: 28),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          '${childData['name']}\'s Medical History',
          style: const TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Basic Information Card
            _buildInfoCard('Basic Information', Icons.person, [
              _buildInfoRow('Full Name', childData['name']),
              _buildInfoRow(
                'Date of Birth',
                '${childData['dateOfBirth'].day}/${childData['dateOfBirth'].month}/${childData['dateOfBirth'].year}',
              ),
              _buildInfoRow('Gender', childData['gender']),
              _buildInfoRow('Guardian', childData['guardianName']),
              _buildInfoRow('Contact', childData['contactNumber']),
            ]),
            const SizedBox(height: 20),

            // Birth Measurements Card
            if (childData['birthWeight'] != null ||
                childData['birthLength'] != null)
              Column(
                children: [
                  _buildInfoCard('Birth Measurements', Icons.monitor_weight, [
                    if (childData['birthWeight'] != null)
                      _buildInfoRow(
                        'Birth Weight',
                        '${childData['birthWeight']} kg',
                      ),
                    if (childData['birthLength'] != null)
                      _buildInfoRow(
                        'Birth Length',
                        '${childData['birthLength']} cm',
                      ),
                  ]),
                  const SizedBox(height: 20),
                ],
              ),

            // Medical Conditions Card
            _buildInfoCard(
              'Medical Conditions',
              Icons.medical_services,
              _buildMedicalConditionsList(childData['healthConditions']),
            ),
            const SizedBox(height: 20),

            // Allergies Card
            _buildInfoCard(
              'Allergies',
              Icons.warning,
              _buildAllergiesList(childData['allergies']),
            ),
            const SizedBox(height: 20),

            // Additional Notes Card
            if (childData['additionalNotes'] != null &&
                childData['additionalNotes'].isNotEmpty)
              Column(
                children: [
                  _buildInfoCard('Additional Notes', Icons.note, [
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      child: Text(
                        childData['additionalNotes'],
                        style: const TextStyle(
                          fontSize: 16,
                          color: Colors.grey,
                        ),
                      ),
                    ),
                  ]),
                  const SizedBox(height: 20),
                ],
              ),

            // Last Updated
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.grey[50],
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                'Last updated: ${DateTime.now().day}/${DateTime.now().month}/${DateTime.now().year}',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.grey[600], fontSize: 12),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoCard(String title, IconData icon, List<Widget> content) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey[300]!),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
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
                  color: Colors.black87,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          ...content,
        ],
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 120,
            child: Text(
              label,
              style: const TextStyle(
                fontWeight: FontWeight.w600,
                color: Colors.grey,
              ),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(fontSize: 16, color: Colors.black87),
            ),
          ),
        ],
      ),
    );
  }

  List<Widget> _buildMedicalConditionsList(List<String> conditions) {
    if (conditions.isEmpty ||
        (conditions.length == 1 && conditions[0] == 'None')) {
      return [
        const Padding(
          padding: EdgeInsets.symmetric(vertical: 8),
          child: Text(
            'No medical conditions reported',
            style: TextStyle(
              fontSize: 16,
              color: Colors.grey,
              fontStyle: FontStyle.italic,
            ),
          ),
        ),
      ];
    }

    return conditions.map((condition) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 6),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Icon(Icons.circle, size: 8, color: Colors.blue),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                condition,
                style: const TextStyle(fontSize: 16, color: Colors.black87),
              ),
            ),
          ],
        ),
      );
    }).toList();
  }

  List<Widget> _buildAllergiesList(List<String> allergies) {
    if (allergies.isEmpty ||
        (allergies.length == 1 && allergies[0] == 'None')) {
      return [
        const Padding(
          padding: EdgeInsets.symmetric(vertical: 8),
          child: Text(
            'No allergies reported',
            style: TextStyle(
              fontSize: 16,
              color: Colors.grey,
              fontStyle: FontStyle.italic,
            ),
          ),
        ),
      ];
    }

    return allergies.map((allergy) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 6),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Icon(Icons.warning_amber, size: 16, color: Colors.orange),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                allergy,
                style: const TextStyle(fontSize: 16, color: Colors.black87),
              ),
            ),
          ],
        ),
      );
    }).toList();
  }
}

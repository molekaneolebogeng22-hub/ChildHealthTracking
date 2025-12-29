// TODO Implement this library.
import 'package:flutter/material.dart';

class RecordsTrackingScreen extends StatelessWidget {
  final Map<String, dynamic> childData;

  const RecordsTrackingScreen({super.key, required this.childData});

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
          "${childData['name'] ?? 'Child'} - Medical Records",
          style: const TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.add, color: Colors.blue),
            onPressed: () => _addNewRecord(context),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Quick Stats
            _buildQuickStats(),
            const SizedBox(height: 24),

            // Medical History Sections
            _buildMedicalHistorySection(),
            const SizedBox(height: 24),

            // Recent Documents
            _buildRecentDocumentsSection(),
            const SizedBox(height: 24),

            // Emergency Information
            _buildEmergencyInfoSection(),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildQuickStats() {
    return Card(
      elevation: 3,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _buildStatItem('Vaccinations', '12', Icons.vaccines, Colors.blue),
            _buildStatItem(
              'Checkups',
              '8',
              Icons.medical_services,
              Colors.green,
            ),
            _buildStatItem(
              'Prescriptions',
              '5',
              Icons.medication,
              Colors.orange,
            ),
            _buildStatItem('Tests', '3', Icons.bloodtype, Colors.red),
          ],
        ),
      ),
    );
  }

  Widget _buildStatItem(
    String label,
    String value,
    IconData icon,
    Color color,
  ) {
    return Column(
      children: [
        Container(
          width: 50,
          height: 50,
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            shape: BoxShape.circle,
          ),
          child: Icon(icon, color: color, size: 24),
        ),
        const SizedBox(height: 8),
        Text(
          value,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        Text(
          label,
          style: const TextStyle(fontSize: 12, color: Colors.grey),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }

  Widget _buildMedicalHistorySection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Medical History',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 16),

        // Conditions
        _buildInfoCard(
          'Medical Conditions',
          Icons.medical_services,
          Colors.red,
          _getMedicalConditions(),
        ),
        const SizedBox(height: 12),

        // Allergies
        _buildInfoCard(
          'Allergies',
          Icons.warning,
          Colors.orange,
          _getAllergies(),
        ),
        const SizedBox(height: 12),

        // Medications
        _buildInfoCard(
          'Current Medications',
          Icons.medication,
          Colors.purple,
          _getCurrentMedications(),
        ),
        const SizedBox(height: 12),

        // Surgeries
        _buildInfoCard(
          'Surgeries & Procedures',
          Icons.health_and_safety,
          Colors.blue,
          _getSurgeries(),
        ),
      ],
    );
  }

  Widget _buildInfoCard(
    String title,
    IconData icon,
    Color color,
    List<String> items,
  ) {
    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, color: color),
                const SizedBox(width: 8),
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            if (items.isNotEmpty)
              ...items
                  .map(
                    (item) => Padding(
                      padding: const EdgeInsets.symmetric(vertical: 4),
                      child: Row(
                        children: [
                          const Icon(Icons.circle, size: 8, color: Colors.grey),
                          const SizedBox(width: 8),
                          Expanded(child: Text(item)),
                        ],
                      ),
                    ),
                  )
                  .toList()
            else
              const Text(
                'No records found',
                style: TextStyle(
                  color: Colors.grey,
                  fontStyle: FontStyle.italic,
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildRecentDocumentsSection() {
    final List<Map<String, dynamic>> recentDocs = [
      {
        'type': 'Vaccination Record',
        'date': '15 Nov 2024',
        'doctor': 'Dr. Smith',
        'category': 'vaccination',
      },
      {
        'type': 'Blood Test Results',
        'date': '10 Nov 2024',
        'doctor': 'Lab Corp',
        'category': 'test',
      },
      {
        'type': 'Growth Checkup',
        'date': '05 Nov 2024',
        'doctor': 'Dr. Johnson',
        'category': 'checkup',
      },
      {
        'type': 'Prescription',
        'date': '01 Nov 2024',
        'doctor': 'Dr. Smith',
        'category': 'prescription',
      },
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Row(
          children: [
            Text(
              'Recent Documents',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            Spacer(),
            Text(
              'View All',
              style: TextStyle(color: Colors.blue, fontWeight: FontWeight.w500),
            ),
          ],
        ),
        const SizedBox(height: 16),
        ...recentDocs.map((doc) => _buildDocumentCard(doc)).toList(),
      ],
    );
  }

  Widget _buildDocumentCard(Map<String, dynamic> doc) {
    Color getCategoryColor(String category) {
      switch (category) {
        case 'vaccination':
          return Colors.blue;
        case 'test':
          return Colors.green;
        case 'checkup':
          return Colors.orange;
        case 'prescription':
          return Colors.purple;
        default:
          return Colors.grey;
      }
    }

    IconData getCategoryIcon(String category) {
      switch (category) {
        case 'vaccination':
          return Icons.vaccines;
        case 'test':
          return Icons.bloodtype;
        case 'checkup':
          return Icons.medical_services;
        case 'prescription':
          return Icons.medication;
        default:
          return Icons.description;
      }
    }

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 1,
      child: ListTile(
        leading: Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: getCategoryColor(doc['category']).withOpacity(0.1),
            shape: BoxShape.circle,
          ),
          child: Icon(
            getCategoryIcon(doc['category']),
            color: getCategoryColor(doc['category']),
            size: 20,
          ),
        ),
        title: Text(doc['type']),
        subtitle: Text('${doc['date']} • ${doc['doctor']}'),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: () => _viewDocumentDetails(doc),
      ),
    );
  }

  Widget _buildEmergencyInfoSection() {
    return Card(
      elevation: 3,
      color: Colors.red[50],
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Row(
              children: [
                Icon(Icons.emergency, color: Colors.red),
                SizedBox(width: 8),
                Text(
                  'Emergency Information',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.red,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            _buildEmergencyInfoRow('Blood Type', 'O+'),
            _buildEmergencyInfoRow('Primary Doctor', 'Dr. Sarah Smith'),
            _buildEmergencyInfoRow('Emergency Contact', '+1 (555) 123-4567'),
            _buildEmergencyInfoRow('Insurance', 'ABC Health Insurance'),
            const SizedBox(height: 8),
            const Text(
              'Important: In case of emergency, show this card to medical personnel.',
              style: TextStyle(
                fontSize: 12,
                color: Colors.red,
                fontStyle: FontStyle.italic,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmergencyInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          SizedBox(
            width: 120,
            child: Text(
              '$label:',
              style: const TextStyle(fontWeight: FontWeight.w500),
            ),
          ),
          Expanded(child: Text(value)),
        ],
      ),
    );
  }

  // Data methods
  List<String> _getMedicalConditions() {
    final conditions = childData['healthConditions'];
    if (conditions is List) {
      return conditions
          .whereType<String>()
          .where((e) => e.isNotEmpty && e != 'None')
          .toList();
    }
    return ['No conditions reported'];
  }

  List<String> _getAllergies() {
    final allergies = childData['allergies'];
    if (allergies is List) {
      return allergies
          .whereType<String>()
          .where((e) => e.isNotEmpty && e != 'None')
          .toList();
    }
    return ['No known allergies'];
  }

  List<String> _getCurrentMedications() {
    // This would come from your data
    return ['Vitamin D Drops', 'Iron Supplement'];
  }

  List<String> _getSurgeries() {
    // This would come from your data
    return ['Tonsillectomy (2023)'];
  }

  // Action methods
  void _addNewRecord(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) => _buildAddRecordSheet(context),
    );
  }

  Widget _buildAddRecordSheet(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Add New Record',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          _buildAddRecordOption(
            context,
            'Vaccination Record',
            Icons.vaccines,
            Colors.blue,
            () => _addVaccinationRecord(context),
          ),
          _buildAddRecordOption(
            context,
            'Medical Checkup',
            Icons.medical_services,
            Colors.green,
            () => _addCheckupRecord(context),
          ),
          _buildAddRecordOption(
            context,
            'Test Results',
            Icons.bloodtype,
            Colors.red,
            () => _addTestRecord(context),
          ),
          _buildAddRecordOption(
            context,
            'Prescription',
            Icons.medication,
            Colors.purple,
            () => _addPrescriptionRecord(context),
          ),
          _buildAddRecordOption(
            context,
            'Other Document',
            Icons.description,
            Colors.grey,
            () => _addOtherRecord(context),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _buildAddRecordOption(
    BuildContext context,
    String title,
    IconData icon,
    Color color,
    VoidCallback onTap,
  ) {
    return ListTile(
      leading: Icon(icon, color: color),
      title: Text(title),
      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      onTap: onTap,
    );
  }

  void _viewDocumentDetails(Map<String, dynamic> doc) {
    // Navigate to document details screen
    print('Viewing document: ${doc['type']}');
  }

  void _addVaccinationRecord(BuildContext context) {
    Navigator.pop(context);
    // Navigate to vaccination record screen
  }

  void _addCheckupRecord(BuildContext context) {
    Navigator.pop(context);
    // Navigate to checkup record screen
  }

  void _addTestRecord(BuildContext context) {
    Navigator.pop(context);
    // Navigate to test record screen
  }

  void _addPrescriptionRecord(BuildContext context) {
    Navigator.pop(context);
    // Navigate to prescription record screen
  }

  void _addOtherRecord(BuildContext context) {
    Navigator.pop(context);
    // Navigate to other record screen
  }
}

import 'package:flutter/material.dart';

class CheckupsScreen extends StatefulWidget {
  final Map<String, dynamic> childData;

  const CheckupsScreen({super.key, required this.childData});

  @override
  State<CheckupsScreen> createState() => _CheckupsScreenState();
}

class _CheckupsScreenState extends State<CheckupsScreen> {
  late List<String> medicalConditions;
  late List<String> allergies;

  @override
  void initState() {
    super.initState();
    medicalConditions = _parseList(widget.childData['medicalConditions']);
    allergies = _parseList(widget.childData['allergies']);
  }

  List<String> _parseList(dynamic data) {
    if (data == null) return [];
    if (data is String) {
      return data.split(',').map((e) => e.trim()).toList();
    } else if (data is List) {
      return data.map((e) => e.toString()).toList();
    }
    return [];
  }

  @override
  Widget build(BuildContext context) {
    final childName = widget.childData['name'] ?? 'Child';

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(
          "$childName - Checkups",
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.blue),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSectionHeader('Medical Conditions'),
            if (medicalConditions.isEmpty)
              _buildEmptyMessage('No medical conditions recorded.')
            else
              _buildListSection(
                medicalConditions,
                Colors.redAccent,
                Icons.medical_services,
              ),

            const SizedBox(height: 24),

            _buildSectionHeader('Allergies'),
            if (allergies.isEmpty)
              _buildEmptyMessage('No allergies recorded.')
            else
              _buildListSection(
                allergies,
                Colors.orangeAccent,
                Icons.warning_amber_rounded,
              ),

            const SizedBox(height: 24),

            _buildSectionHeader('Upcoming Checkups'),
            _buildUpcomingCard(
              title: "6-Month Developmental Check",
              date: "20/10/2025",
              notes:
                  "Ensure vaccination records and weight check are up to date.",
            ),
            const SizedBox(height: 16),
            _buildUpcomingCard(
              title: "1-Year Vision & Hearing Screening",
              date: "15/04/2026",
              notes: "Assess eye tracking and hearing response.",
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
          color: Colors.black87,
        ),
      ),
    );
  }

  Widget _buildEmptyMessage(String message) {
    return Card(
      elevation: 1,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Text(
          message,
          style: const TextStyle(color: Colors.grey),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }

  Widget _buildListSection(List<String> items, Color color, IconData icon) {
    return Column(
      children: items.map((item) {
        return Card(
          margin: const EdgeInsets.symmetric(vertical: 6),
          elevation: 2,
          child: ListTile(
            leading: Icon(icon, color: color),
            title: Text(
              item,
              style: const TextStyle(fontWeight: FontWeight.w500),
            ),
            trailing: const Icon(Icons.chevron_right, color: Colors.grey),
            onTap: () => _showDangerSignsDialog(item),
          ),
        );
      }).toList(),
    );
  }

  void _showDangerSignsDialog(String conditionOrAllergy) {
    final dangerSigns = _getDangerSigns(conditionOrAllergy);

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(
          'Danger Signs for $conditionOrAllergy',
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        content: dangerSigns.isNotEmpty
            ? Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: dangerSigns
                    .map(
                      (sign) => Padding(
                        padding: const EdgeInsets.symmetric(vertical: 4),
                        child: Row(
                          children: [
                            const Icon(
                              Icons.warning,
                              color: Colors.red,
                              size: 18,
                            ),
                            const SizedBox(width: 8),
                            Expanded(child: Text(sign)),
                          ],
                        ),
                      ),
                    )
                    .toList(),
              )
            : const Text(
                'No specific danger signs recorded for this condition.',
                style: TextStyle(color: Colors.grey),
              ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close', style: TextStyle(color: Colors.blue)),
          ),
        ],
      ),
    );
  }

  List<String> _getDangerSigns(String condition) {
    // You can expand this map with more real medical data later
    final Map<String, List<String>> dangerSignsMap = {
      'Asthma': [
        'Shortness of breath not relieved by inhaler',
        'Bluish lips or fingers',
        'Severe chest tightness',
      ],
      'Diabetes': [
        'Unusual tiredness or confusion',
        'High blood sugar over 15 mmol/L',
        'Vomiting or dehydration',
      ],
      'Peanut Allergy': [
        'Swelling of lips, eyes, or throat',
        'Difficulty breathing',
        'Skin hives or rash after eating peanuts',
      ],
      'Eczema': [
        'Severe itching or open sores',
        'Infection signs (pus or redness)',
      ],
    };

    return dangerSignsMap[condition] ?? [];
  }

  Widget _buildUpcomingCard({
    required String title,
    required String date,
    required String notes,
  }) {
    return Card(
      elevation: 3,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
            ),
            const SizedBox(height: 4),
            Text(
              "Date: $date",
              style: const TextStyle(color: Colors.grey, fontSize: 14),
            ),
            const SizedBox(height: 8),
            Text(notes),
          ],
        ),
      ),
    );
  }
}

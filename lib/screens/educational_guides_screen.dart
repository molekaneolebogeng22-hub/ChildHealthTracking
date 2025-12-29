// screens/educational_guides_screen.dart
import 'package:flutter/material.dart';

class GrowthStandardsScreen extends StatelessWidget {
  const GrowthStandardsScreen({super.key});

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
        title: const Text(
          'Growth & Development Guide',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header Section
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.green.shade50, Colors.blue.shade50],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Child Growth Standards',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.green.shade800,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Understanding your child\'s growth patterns and developmental milestones',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey.shade700,
                      height: 1.4,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Growth Standards
            _buildSectionTitle('Growth Measurements'),
            const SizedBox(height: 16),
            _buildInfoCard(
              'Weight-for-Age',
              'Tracks if child\'s weight is appropriate for their age\nHelps identify underweight or overweight conditions',
              Icons.monitor_weight,
              Colors.orange,
            ),
            const SizedBox(height: 12),
            _buildInfoCard(
              'Height-for-Age',
              'Measures linear growth and stunting\nIndicates long-term nutritional status',
              Icons.straighten,
              Colors.green,
            ),
            const SizedBox(height: 12),
            _buildInfoCard(
              'Head Circumference',
              'Monitors brain growth and development\nImportant for detecting microcephaly or macrocephaly',
              Icons.psychology,
              Colors.blue,
            ),
            const SizedBox(height: 24),

            // Developmental Milestones
            _buildSectionTitle('Key Developmental Milestones'),
            const SizedBox(height: 16),

            _buildMilestoneSection('0-3 Months', [
              'Responds to sounds',
              'Smiles socially',
              'Follows objects with eyes',
              'Makes cooing sounds',
            ]),
            const SizedBox(height: 16),

            _buildMilestoneSection('4-6 Months', [
              'Rolls over both ways',
              'Sits with support',
              'Laughs and babbles',
              'Reaches for objects',
            ]),
            const SizedBox(height: 16),

            _buildMilestoneSection('7-9 Months', [
              'Sits without support',
              'Crawls or scoots',
              'Uses pincer grasp',
              'Says "mama" or "dada"',
            ]),
            const SizedBox(height: 16),

            _buildMilestoneSection('10-12 Months', [
              'Pulls to stand',
              'Cruises along furniture',
              'Says first words',
              'Follows simple commands',
            ]),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.bold,
        color: Colors.black87,
      ),
    );
  }

  Widget _buildInfoCard(
    String title,
    String description,
    IconData icon,
    Color color,
  ) {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: color, size: 28),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: color,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    description,
                    style: const TextStyle(
                      fontSize: 14,
                      color: Colors.grey,
                      height: 1.4,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMilestoneSection(String ageRange, List<String> milestones) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              ageRange,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.blue,
              ),
            ),
            const SizedBox(height: 12),
            Column(
              children: milestones
                  .map(
                    (milestone) => Padding(
                      padding: const EdgeInsets.symmetric(vertical: 4),
                      child: Row(
                        children: [
                          Icon(
                            Icons.check_circle,
                            color: Colors.green.shade600,
                            size: 20,
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              milestone,
                              style: const TextStyle(fontSize: 14),
                            ),
                          ),
                        ],
                      ),
                    ),
                  )
                  .toList(),
            ),
          ],
        ),
      ),
    );
  }
}

class RecordsKeepingScreen extends StatelessWidget {
  const RecordsKeepingScreen({super.key});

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
        title: const Text(
          'Essential Health Records',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header Section
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.purple.shade50, Colors.blue.shade50],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Essential Health Records',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.purple.shade800,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Important documents and information to maintain for your child\'s health',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey.shade700,
                      height: 1.4,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Records Sections
            _buildRecordSection(
              'Vaccination Records',
              Icons.vaccines,
              Colors.blue,
              [
                'Vaccine dates and types',
                'Batch numbers',
                'Healthcare provider details',
                'Next due dates',
              ],
            ),
            const SizedBox(height: 16),

            _buildRecordSection(
              'Growth Charts',
              Icons.auto_graph,
              Colors.green,
              [
                'Weight measurements',
                'Height/length records',
                'Head circumference',
                'BMI calculations',
              ],
            ),
            const SizedBox(height: 16),

            _buildRecordSection(
              'Medical History',
              Icons.medical_services,
              Colors.red,
              [
                'Illnesses and infections',
                'Chronic conditions',
                'Hospitalizations',
                'Surgeries and procedures',
              ],
            ),
            const SizedBox(height: 16),

            _buildRecordSection(
              'Developmental Records',
              Icons.child_care,
              Colors.orange,
              [
                'Milestone achievements',
                'Screening results',
                'Specialist consultations',
                'Therapy sessions',
              ],
            ),
            const SizedBox(height: 16),

            _buildRecordSection(
              'Medication Log',
              Icons.medication,
              Colors.purple,
              [
                'Prescription medications',
                'Dosage and frequency',
                'Allergies and reactions',
                'Over-the-counter drugs',
              ],
            ),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  Widget _buildRecordSection(
    String title,
    IconData icon,
    Color color,
    List<String> items,
  ) {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.1),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(icon, color: color, size: 24),
                ),
                const SizedBox(width: 12),
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: color,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Column(
              children: items
                  .map(
                    (item) => Padding(
                      padding: const EdgeInsets.symmetric(vertical: 6),
                      child: Row(
                        children: [
                          const SizedBox(width: 8),
                          Icon(
                            Icons.circle,
                            size: 6,
                            color: Colors.grey.shade600,
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              item,
                              style: const TextStyle(
                                fontSize: 14,
                                color: Colors.grey,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  )
                  .toList(),
            ),
          ],
        ),
      ),
    );
  }
}

class CheckupsScheduleScreen extends StatelessWidget {
  const CheckupsScheduleScreen({super.key});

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
        title: const Text(
          'Checkups Schedule Guide',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header Section
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.orange.shade50, Colors.red.shade50],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Routine Health Checkups',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.orange.shade800,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Essential medical visits for monitoring your child\'s health and development',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey.shade700,
                      height: 1.4,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Checkup Schedule
            _buildCheckupItem('Newborn (0-2 weeks)', 'Birth', [
              'Physical examination',
              'Weight and measurements',
              'Hearing screening',
              'Metabolic screening',
            ]),
            const SizedBox(height: 16),

            _buildCheckupItem('1 Month', '1 month', [
              'Growth assessment',
              'Feeding evaluation',
              'Developmental screening',
              'Vaccinations if needed',
            ]),
            const SizedBox(height: 16),

            _buildCheckupItem('2 Months', '2 months', [
              'First major vaccinations',
              'Growth monitoring',
              'Physical examination',
              'Parental guidance',
            ]),
            const SizedBox(height: 16),

            _buildCheckupItem('4 Months', '4 months', [
              'Vaccination schedule',
              'Developmental milestones',
              'Nutrition assessment',
              'Sleep patterns review',
            ]),
            const SizedBox(height: 16),

            _buildCheckupItem('6 Months', '6 months', [
              'Growth and development',
              'Solid foods introduction',
              'Vaccination boosters',
              'Oral health check',
            ]),
            const SizedBox(height: 16),

            _buildCheckupItem('9 Months', '9 months', [
              'Comprehensive examination',
              'Developmental assessment',
              'Nutrition evaluation',
              'Safety guidance',
            ]),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  Widget _buildCheckupItem(String title, String age, List<String> procedures) {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: Colors.blue,
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.blue.shade100,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    age,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: Colors.blue,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Column(
              children: procedures
                  .map(
                    (procedure) => Padding(
                      padding: const EdgeInsets.symmetric(vertical: 4),
                      child: Row(
                        children: [
                          Icon(
                            Icons.medical_services,
                            size: 16,
                            color: Colors.green.shade600,
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              procedure,
                              style: const TextStyle(fontSize: 14),
                            ),
                          ),
                        ],
                      ),
                    ),
                  )
                  .toList(),
            ),
          ],
        ),
      ),
    );
  }
}

class ImmunizationGuideScreen extends StatelessWidget {
  const ImmunizationGuideScreen({super.key});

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
        title: const Text(
          'Immunization Guide',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header Section
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.blue.shade50, Colors.green.shade50],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Childhood Immunization Schedule',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.blue.shade800,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Complete vaccination timeline from birth to adolescence',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey.shade700,
                      height: 1.4,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Main Vaccination Schedule
            _buildSectionTitle('Vaccination Schedule'),
            const SizedBox(height: 16),

            // Table Header
            Container(
              decoration: BoxDecoration(
                color: Colors.blue.shade50,
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(12),
                  topRight: Radius.circular(12),
                ),
              ),
              child: const Padding(
                padding: EdgeInsets.all(12),
                child: Row(
                  children: [
                    Expanded(
                      flex: 2,
                      child: Text(
                        'Age',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.blue,
                        ),
                      ),
                    ),
                    Expanded(
                      flex: 2,
                      child: Text(
                        'Vaccine',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.blue,
                        ),
                      ),
                    ),
                    Expanded(
                      flex: 3,
                      child: Text(
                        'Route & Site',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.blue,
                        ),
                      ),
                    ),
                    Expanded(
                      flex: 2,
                      child: Text(
                        'Batch',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.blue,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Birth Vaccinations
            _buildVaccineRow('Birth', 'BCG', 'Intradermal Right arm', 'Oxy'),
            _buildVaccineRow('', 'OPV0', 'Oral', 'Poy'),
            _buildVaccineRow('', 'OPV1', 'Oral', 'Poy'),

            // 6 Weeks Vaccinations
            _buildVaccineRow('6 weeks', 'Rotavirus 1', 'Oral', 'ROCK'),
            _buildVaccineRow('', 'PCV1', 'IM Right thigh', ''),
            _buildVaccineRow(
              '',
              'Hexavalent (DTaP-IPV-Hib-HBV)1',
              'IM Left thigh',
              'OCI',
            ),

            // 10 Weeks Vaccinations
            _buildVaccineRow(
              '10 weeks',
              'Hexavalent (DTaP-IPV-Hib-HBV)2',
              'IM Left thigh',
              'OU',
            ),

            // 14 Weeks Vaccinations
            _buildVaccineRow('14 weeks', 'Rotavirus 2', 'Oral', 'ROUT'),
            _buildVaccineRow('', 'PCV2', 'IM Right thigh', 'OCE'),
            _buildVaccineRow(
              '',
              'Hexavalent (DTaP-IPV-Hib-HBV)3',
              'IM Left thigh',
              'HEX',
            ),

            // 6 Months Vaccinations
            _buildVaccineRow('6 months', 'Measles 1', 'S/C Left thigh', 'CJ'),

            // 9 Months Vaccinations
            _buildVaccineRow('9 months', 'PCV 3', 'IM Right Thigh', 'Loh Ex V'),

            // 12 Months Vaccinations
            _buildVaccineRow('12 months', 'Measles 2', 'S/C Right arm', 'oI'),

            // 18 Months Vaccinations
            _buildVaccineRow(
              '18 months',
              'Hexavalent (DTaP-IPV-Hib-HBV)4',
              'IM Left arm',
              '',
            ),

            // 6 Years Vaccinations
            _buildVaccineRow('6 years', 'Td', 'IM Left arm', ''),

            // 12 Years Vaccinations
            _buildVaccineRow('12 years', 'Td', 'IM Left arm', ''),

            const SizedBox(height: 32),

            // Additional Vaccinations Section
            _buildSectionTitle('Additional Vaccinations'),
            const SizedBox(height: 16),

            // HPV Vaccination Header
            Container(
              decoration: BoxDecoration(
                color: Colors.purple.shade50,
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(12),
                  topRight: Radius.circular(12),
                ),
              ),
              child: const Padding(
                padding: EdgeInsets.all(12),
                child: Row(
                  children: [
                    Expanded(
                      flex: 2,
                      child: Text(
                        'Girls',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.purple,
                        ),
                      ),
                    ),
                    Expanded(
                      flex: 2,
                      child: Text(
                        'Vaccine',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.purple,
                        ),
                      ),
                    ),
                    Expanded(
                      flex: 3,
                      child: Text(
                        'Route & Site',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.purple,
                        ),
                      ),
                    ),
                    Expanded(
                      flex: 2,
                      child: Text(
                        'Batch',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.purple,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // HPV Vaccinations
            _buildAdditionalVaccineRow(
              '9 years and older',
              'HPV1',
              'IM Non-dominant arm',
              '',
            ),
            _buildAdditionalVaccineRow('', 'HPV2', '', ''),

            const SizedBox(height: 24),

            // Vaccine Information Key
            Card(
              elevation: 2,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Vaccine Abbreviations Key',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.blue.shade800,
                      ),
                    ),
                    const SizedBox(height: 12),
                    _buildVaccineKeyItem(
                      'BCG',
                      'Bacillus Calmette-Guérin (Tuberculosis)',
                    ),
                    _buildVaccineKeyItem('OPV', 'Oral Polio Vaccine'),
                    _buildVaccineKeyItem(
                      'PCV',
                      'Pneumococcal Conjugate Vaccine',
                    ),
                    _buildVaccineKeyItem(
                      'DTaP',
                      'Diphtheria, Tetanus, acellular Pertussis',
                    ),
                    _buildVaccineKeyItem('IPV', 'Inactivated Polio Vaccine'),
                    _buildVaccineKeyItem(
                      'Hib',
                      'Haemophilus influenzae type b',
                    ),
                    _buildVaccineKeyItem('HBV', 'Hepatitis B Vaccine'),
                    _buildVaccineKeyItem('Td', 'Tetanus, diphtheria (adult)'),
                    _buildVaccineKeyItem('HPV', 'Human Papillomavirus Vaccine'),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 24),

            // Important Notes
            Card(
              elevation: 2,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Important Notes',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.orange.shade800,
                      ),
                    ),
                    const SizedBox(height: 12),
                    _buildNoteItem(
                      'Consult your pediatrician for exact timing and doses',
                    ),
                    _buildNoteItem(
                      'Some vaccines require multiple doses for full protection',
                    ),
                    _buildNoteItem('Keep vaccination records in a safe place'),
                    _buildNoteItem(
                      'Report any adverse reactions to healthcare provider immediately',
                    ),
                    _buildNoteItem(
                      'Schedule may vary based on individual health conditions',
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  Widget _buildVaccineRow(
    String age,
    String vaccine,
    String routeSite,
    String batch,
  ) {
    return Container(
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: Colors.grey.shade300)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            Expanded(
              flex: 2,
              child: Text(
                age,
                style: TextStyle(
                  fontWeight: age.isNotEmpty
                      ? FontWeight.w600
                      : FontWeight.normal,
                  color: age.isNotEmpty
                      ? Colors.blue.shade800
                      : Colors.grey.shade600,
                ),
              ),
            ),
            Expanded(
              flex: 2,
              child: Text(vaccine, style: const TextStyle(fontSize: 14)),
            ),
            Expanded(
              flex: 3,
              child: Text(routeSite, style: const TextStyle(fontSize: 14)),
            ),
            Expanded(
              flex: 2,
              child: Text(batch, style: const TextStyle(fontSize: 14)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAdditionalVaccineRow(
    String age,
    String vaccine,
    String routeSite,
    String batch,
  ) {
    return Container(
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: Colors.grey.shade300)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            Expanded(
              flex: 2,
              child: Text(
                age,
                style: TextStyle(
                  fontWeight: age.isNotEmpty
                      ? FontWeight.w600
                      : FontWeight.normal,
                  color: age.isNotEmpty
                      ? Colors.purple.shade800
                      : Colors.grey.shade600,
                ),
              ),
            ),
            Expanded(
              flex: 2,
              child: Text(vaccine, style: const TextStyle(fontSize: 14)),
            ),
            Expanded(
              flex: 3,
              child: Text(routeSite, style: const TextStyle(fontSize: 14)),
            ),
            Expanded(
              flex: 2,
              child: Text(batch, style: const TextStyle(fontSize: 14)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildVaccineKeyItem(String abbreviation, String fullName) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
            decoration: BoxDecoration(
              color: Colors.blue.shade100,
              borderRadius: BorderRadius.circular(4),
            ),
            child: Text(
              abbreviation,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                color: Colors.blue.shade800,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(child: Text(fullName, style: const TextStyle(fontSize: 14))),
        ],
      ),
    );
  }

  Widget _buildNoteItem(String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.info, size: 16, color: Colors.orange.shade600),
          const SizedBox(width: 8),
          Expanded(child: Text(text, style: const TextStyle(fontSize: 14))),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.bold,
        color: Colors.black87,
      ),
    );
  }
}

class AppointmentGuideScreen extends StatelessWidget {
  const AppointmentGuideScreen({super.key});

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
        title: const Text(
          'Appointment Guide',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header Section
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.red.shade50, Colors.orange.shade50],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Healthcare Appointment Planning',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.red.shade800,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Tips for scheduling and preparing for medical appointments',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey.shade700,
                      height: 1.4,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Preparation Tips
            _buildSectionTitle('Before Appointment'),
            Card(
              elevation: 2,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    _buildTipItem('Write down questions and concerns'),
                    _buildTipItem('Bring vaccination records'),
                    _buildTipItem('Note any symptoms or changes'),
                    _buildTipItem('Prepare insurance information'),
                    _buildTipItem('Bring list of current medications'),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),

            // During Appointment
            _buildSectionTitle('During Appointment'),
            Card(
              elevation: 2,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    _buildTipItem('Ask about growth and development'),
                    _buildTipItem('Discuss nutrition and feeding'),
                    _buildTipItem('Review vaccination schedule'),
                    _buildTipItem('Address sleep and behavior concerns'),
                    _buildTipItem('Get clarification on instructions'),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),

            // After Appointment
            _buildSectionTitle('After Appointment'),
            Card(
              elevation: 2,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    _buildTipItem('Schedule next appointment'),
                    _buildTipItem('Update health records'),
                    _buildTipItem('Follow medication instructions'),
                    _buildTipItem('Monitor for side effects'),
                    _buildTipItem('Contact doctor with concerns'),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  Widget _buildTipItem(String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Icon(Icons.check_circle, size: 20, color: Colors.green.shade600),
          const SizedBox(width: 12),
          Expanded(child: Text(text, style: const TextStyle(fontSize: 14))),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.bold,
        color: Colors.black87,
      ),
    );
  }
}

class HealthReportsScreen extends StatelessWidget {
  const HealthReportsScreen({super.key});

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
        title: const Text(
          'Health Reports Guide',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header Section
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.teal.shade50, Colors.blue.shade50],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Understanding Health Reports',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.teal.shade800,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'How to interpret and manage your child\'s health documentation',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey.shade700,
                      height: 1.4,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Report Types
            _buildReportType('Growth Charts', [
              'Track weight, height, and head circumference',
              'Compare with percentile ranges',
              'Monitor growth patterns over time',
            ], Icons.auto_graph),
            const SizedBox(height: 16),

            _buildReportType('Laboratory Results', [
              'Blood tests and screenings',
              'Urine analysis',
              'Genetic testing results',
            ], Icons.science),
            const SizedBox(height: 16),

            _buildReportType('Imaging Reports', [
              'X-ray interpretations',
              'Ultrasound findings',
              'MRI and CT scan results',
            ], Icons.photo_library),
            const SizedBox(height: 16),

            _buildReportType('Specialist Consultations', [
              'Pediatric specialist notes',
              'Therapy progress reports',
              'Surgical reports if applicable',
            ], Icons.medical_services),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  Widget _buildReportType(String title, List<String> details, IconData icon) {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, size: 28, color: Colors.teal),
                const SizedBox(width: 12),
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: Colors.teal,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Column(
              children: details
                  .map(
                    (detail) => Padding(
                      padding: const EdgeInsets.symmetric(vertical: 4),
                      child: Row(
                        children: [
                          const SizedBox(width: 8),
                          Icon(
                            Icons.circle,
                            size: 6,
                            color: Colors.grey.shade600,
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              detail,
                              style: const TextStyle(fontSize: 14),
                            ),
                          ),
                        ],
                      ),
                    ),
                  )
                  .toList(),
            ),
          ],
        ),
      ),
    );
  }
}

class SettingsGuideScreen extends StatelessWidget {
  const SettingsGuideScreen({super.key});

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
        title: const Text(
          'App Settings Guide',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header Section
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.grey.shade50, Colors.blue.shade50],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'App Settings & Preferences',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.grey.shade800,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Customize your HealthChild experience and manage preferences',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey.shade700,
                      height: 1.4,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Settings Categories
            _buildSettingCategory('Profile Management', [
              'Update parent/guardian information',
              'Manage child profiles',
              'Set emergency contacts',
              'Configure notification preferences',
            ]),
            const SizedBox(height: 16),

            _buildSettingCategory('Privacy & Security', [
              'Data backup and sync settings',
              'Privacy controls',
              'Password management',
              'Data sharing preferences',
            ]),
            const SizedBox(height: 16),

            _buildSettingCategory('Notification Settings', [
              'Vaccination reminders',
              'Appointment alerts',
              'Growth milestone notifications',
              'Health checkup reminders',
            ]),
            const SizedBox(height: 16),

            _buildSettingCategory('Display Preferences', [
              'Theme selection (Light/Dark)',
              'Language settings',
              'Measurement units',
              'Date format preferences',
            ]),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  Widget _buildSettingCategory(String title, List<String> features) {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: Colors.blue,
              ),
            ),
            const SizedBox(height: 12),
            Column(
              children: features
                  .map(
                    (feature) => Padding(
                      padding: const EdgeInsets.symmetric(vertical: 4),
                      child: Row(
                        children: [
                          Icon(
                            Icons.settings,
                            size: 16,
                            color: Colors.grey.shade600,
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              feature,
                              style: const TextStyle(fontSize: 14),
                            ),
                          ),
                        ],
                      ),
                    ),
                  )
                  .toList(),
            ),
          ],
        ),
      ),
    );
  }
}

class HelpSupportScreen extends StatelessWidget {
  const HelpSupportScreen({super.key});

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
        title: const Text(
          'Help & Support',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header Section
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.brown.shade50, Colors.orange.shade50],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Help & Support Center',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.brown.shade800,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Get assistance and learn how to use HealthChild effectively',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey.shade700,
                      height: 1.4,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Support Options
            _buildSupportOption(
              'Frequently Asked Questions',
              Icons.help_outline,
              Colors.blue,
              'Find answers to common questions about using the app',
            ),
            const SizedBox(height: 16),

            _buildSupportOption(
              'Contact Support',
              Icons.contact_support,
              Colors.green,
              'Get in touch with our support team for assistance',
            ),
            const SizedBox(height: 16),

            _buildSupportOption(
              'User Guides',
              Icons.menu_book,
              Colors.orange,
              'Step-by-step guides for all app features',
            ),
            const SizedBox(height: 16),

            _buildSupportOption(
              'Video Tutorials',
              Icons.video_library,
              Colors.purple,
              'Watch video demonstrations of app functionality',
            ),
            const SizedBox(height: 16),

            _buildSupportOption(
              'Feedback & Suggestions',
              Icons.feedback,
              Colors.red,
              'Share your experience and suggest improvements',
            ),
            const SizedBox(height: 32),

            // Emergency Information
            Card(
              elevation: 3,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.warning, size: 24, color: Colors.red),
                        const SizedBox(width: 12),
                        const Text(
                          'Emergency Contact',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                            color: Colors.red,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      'For medical emergencies, please contact your local emergency services immediately.',
                      style: TextStyle(fontSize: 14, color: Colors.grey),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Emergency: 911 (or your local emergency number)',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: Colors.red,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  Widget _buildSupportOption(
    String title,
    IconData icon,
    Color color,
    String description,
  ) {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: color, size: 28),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: color,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    description,
                    style: const TextStyle(fontSize: 14, color: Colors.grey),
                  ),
                ],
              ),
            ),
            Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
          ],
        ),
      ),
    );
  }
}

// TODO Implement this library.
import 'package:flutter/material.dart';

class AppointmentsOverviewScreen extends StatelessWidget {
  const AppointmentsOverviewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Medical Appointments Guide'),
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
              'Managing Medical Appointments',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Text(
              'Essential information for scheduling and preparing for medical visits',
              style: TextStyle(color: Colors.grey[600]),
            ),
            const SizedBox(height: 30),

            // Types of Appointments
            _buildAppointmentCard('Well-Child Visits', [
              'Regular checkups for healthy children',
              'Schedule: Birth, 1, 2, 4, 6, 9, 12, 15, 18, 24 months',
              'Then annually until age 21',
              'Includes growth monitoring and vaccinations',
            ]),
            _buildAppointmentCard('Vaccination Appointments', [
              'Follow recommended immunization schedule',
              'Bring vaccination record card',
              'Prepare for possible side effects',
              'Schedule follow-up doses',
            ]),
            _buildAppointmentCard('Sick Visits', [
              'For acute illnesses or injuries',
              'Schedule same-day when possible',
              'Bring list of symptoms and medications',
              'Note temperature and other vital signs',
            ]),
            _buildAppointmentCard('Specialist Consultations', [
              'Referrals from primary doctor',
              'Bring relevant test results',
              'Prepare specific questions',
              'Follow-up with primary doctor',
            ]),
            _buildAppointmentCard('Dental Visits', [
              'First visit by age 1 or first tooth',
              'Regular cleanings every 6 months',
              'Discuss fluoride and oral hygiene',
              'Monitor tooth development',
            ]),
            _buildAppointmentCard('Vision and Hearing Tests', [
              'Newborn screening at birth',
              'Regular checks during well visits',
              'School-age vision screening',
              'Specialist referral if issues detected',
            ]),

            // Preparation Tips
            const SizedBox(height: 30),
            const Text(
              'Appointment Preparation Tips',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            _buildTipCard('Before Appointment', [
              'Write down questions and concerns',
              'Bring insurance card and ID',
              'Prepare vaccination records',
              'List current medications and allergies',
            ]),
            _buildTipCard('During Appointment', [
              'Ask the most important questions first',
              'Take notes on doctor\'s recommendations',
              'Discuss growth and development',
              'Request written instructions if needed',
            ]),
            _buildTipCard('After Appointment', [
              'Schedule next appointment before leaving',
              'Update health records with new information',
              'Follow medication instructions carefully',
              'Call office with any follow-up questions',
            ]),

            // Importance Section
            const SizedBox(height: 30),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.red[50],
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Why Regular Appointments Matter:',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '• Preventive care and early detection\n'
                    '• Continuous growth monitoring\n'
                    '• Timely vaccinations\n'
                    '• Building relationship with healthcare provider\n'
                    '• Addressing developmental concerns early',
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

  Widget _buildAppointmentCard(String title, List<String> details) {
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
          Text(
            title,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.blue,
            ),
          ),
          const SizedBox(height: 12),
          Column(
            children: details
                .map(
                  (detail) => Padding(
                    padding: const EdgeInsets.symmetric(vertical: 4),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Icon(Icons.circle, size: 8, color: Colors.blue),
                        const SizedBox(width: 8),
                        Expanded(child: Text(detail)),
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

  Widget _buildTipCard(String when, List<String> tips) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.green[50],
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            when,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              color: Colors.green,
            ),
          ),
          const SizedBox(height: 8),
          Column(
            children: tips
                .map(
                  (tip) => Padding(
                    padding: const EdgeInsets.symmetric(vertical: 2),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Icon(
                          Icons.lightbulb_outline,
                          size: 16,
                          color: Colors.green,
                        ),
                        const SizedBox(width: 8),
                        Expanded(child: Text(tip)),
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

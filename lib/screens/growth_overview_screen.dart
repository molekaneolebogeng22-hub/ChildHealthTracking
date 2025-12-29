import 'package:flutter/material.dart';

class GrowthOverviewScreen extends StatelessWidget {
  const GrowthOverviewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Growth & Development Guide'),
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
              'Child Growth Standards',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Text(
              'Understanding your child\'s growth patterns and developmental milestones',
              style: TextStyle(color: Colors.grey[600]),
            ),
            const SizedBox(height: 30),

            // Growth Charts Info
            _buildInfoCard(
              'Weight-for-Age',
              'Tracks if child\'s weight is appropriate for their age',
              'Helps identify underweight or overweight conditions',
            ),
            const SizedBox(height: 16),
            _buildInfoCard(
              'Height-for-Age',
              'Measures linear growth and stunting',
              'Indicates long-term nutritional status',
            ),
            const SizedBox(height: 16),
            _buildInfoCard(
              'Head Circumference',
              'Monitors brain growth and development',
              'Important for detecting microcephaly or macrocephaly',
            ),

            // Developmental Milestones
            const SizedBox(height: 30),
            const Text(
              'Key Developmental Milestones',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),

            _buildMilestoneCard('0-3 Months', [
              'Lifts head briefly during tummy time',
              'Follows objects with eyes',
              'Responds to sounds',
              'Smiles socially',
            ]),
            _buildMilestoneCard('4-6 Months', [
              'Rolls over both ways',
              'Sits with support',
              'Laughs and babbles',
              'Reaches for objects',
            ]),
            _buildMilestoneCard('7-9 Months', [
              'Sits without support',
              'Crawls or scoots',
              'Uses pincer grasp',
              'Says "mama" or "dada"',
            ]),
            _buildMilestoneCard('10-12 Months', [
              'Pulls to stand',
              'Cruises along furniture',
              'Says first words',
              'Follows simple commands',
            ]),

            // Importance Section
            const SizedBox(height: 30),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.green[50],
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Why Track Growth:',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '• Early detection of growth issues\n'
                    '• Monitor nutritional status\n'
                    '• Track developmental progress\n'
                    '• Identify potential health concerns\n'
                    '• Ensure timely interventions',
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

  Widget _buildInfoCard(String title, String description, String importance) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.blue[50],
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.blue[100]!),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
          const SizedBox(height: 8),
          Text(description),
          const SizedBox(height: 4),
          Text(
            importance,
            style: TextStyle(color: Colors.grey[600], fontSize: 12),
          ),
        ],
      ),
    );
  }

  Widget _buildMilestoneCard(String age, List<String> milestones) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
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
            age,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              color: Colors.blue,
            ),
          ),
          const SizedBox(height: 8),
          Column(
            children: milestones
                .map(
                  (milestone) => Padding(
                    padding: const EdgeInsets.symmetric(vertical: 2),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Icon(
                          Icons.check_circle,
                          size: 16,
                          color: Colors.green,
                        ),
                        const SizedBox(width: 8),
                        Expanded(child: Text(milestone)),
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

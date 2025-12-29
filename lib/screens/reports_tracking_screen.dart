import 'package:flutter/material.dart';

class ReportsTrackingScreen extends StatelessWidget {
  final Map<String, dynamic> childData;

  const ReportsTrackingScreen({super.key, required this.childData});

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
          "${childData['name'] ?? 'Child'} - Health Reports",
          style: const TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.download, color: Colors.blue),
            onPressed: () => _downloadReport(context),
          ),
          IconButton(
            icon: const Icon(Icons.share, color: Colors.blue),
            onPressed: () => _shareReport(context),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Summary Cards
            _buildSummaryCards(),
            const SizedBox(height: 24),

            // Growth Analytics
            _buildGrowthAnalyticsSection(),
            const SizedBox(height: 24),

            // Immunization Progress
            _buildImmunizationProgressSection(),
            const SizedBox(height: 24),

            // Health Trends
            _buildHealthTrendsSection(),
            const SizedBox(height: 24),

            // Recent Activities
            _buildRecentActivitiesSection(),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildSummaryCards() {
    return Row(
      children: [
        Expanded(
          child: _buildSummaryCard(
            'Growth Status',
            'Normal',
            Icons.auto_graph,
            Colors.green,
            '85th Percentile',
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _buildSummaryCard(
            'Vaccinations',
            '12/15',
            Icons.vaccines,
            Colors.blue,
            '80% Complete',
          ),
        ),
      ],
    );
  }

  Widget _buildSummaryCard(
    String title,
    String value,
    IconData icon,
    Color color,
    String subtitle,
  ) {
    return Card(
      elevation: 3,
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
                  child: Icon(icon, color: color, size: 20),
                ),
                const Spacer(),
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              title,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: Colors.grey,
              ),
            ),
            Text(
              subtitle,
              style: TextStyle(
                fontSize: 12,
                color: color,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildGrowthAnalyticsSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Growth Analytics',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 16),

        // Weight Progress
        _buildProgressCard(
          'Weight Progress',
          'Current: 12.5 kg',
          'Birth: 3.2 kg',
          Colors.blue,
          0.85,
        ),
        const SizedBox(height: 12),

        // Height Progress
        _buildProgressCard(
          'Height Progress',
          'Current: 85 cm',
          'Birth: 50 cm',
          Colors.green,
          0.78,
        ),
        const SizedBox(height: 12),

        // Head Circumference
        _buildProgressCard(
          'Head Circumference',
          'Current: 47 cm',
          'Birth: 35 cm',
          Colors.orange,
          0.92,
        ),
      ],
    );
  }

  Widget _buildProgressCard(
    String title,
    String currentValue,
    String birthValue,
    Color color,
    double progress,
  ) {
    return Card(
      elevation: 2,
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
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    '${(progress * 100).toInt()}%',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: color,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            LinearProgressIndicator(
              value: progress,
              backgroundColor: Colors.grey[200],
              valueColor: AlwaysStoppedAnimation<Color>(color),
              minHeight: 8,
              borderRadius: BorderRadius.circular(4),
            ),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  birthValue,
                  style: const TextStyle(fontSize: 12, color: Colors.grey),
                ),
                Text(
                  currentValue,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: color,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildImmunizationProgressSection() {
    final int completedVaccines = 12;
    final int totalVaccines = 15;
    final double progress = completedVaccines / totalVaccines;

    return Card(
      elevation: 3,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Row(
              children: [
                Icon(Icons.vaccines, color: Colors.blue),
                SizedBox(width: 8),
                Text(
                  'Immunization Progress',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ],
            ),
            const SizedBox(height: 16),
            LinearProgressIndicator(
              value: progress,
              backgroundColor: Colors.grey[200],
              valueColor: AlwaysStoppedAnimation<Color>(Colors.blue),
              minHeight: 12,
              borderRadius: BorderRadius.circular(6),
            ),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '$completedVaccines/$totalVaccines vaccines completed',
                  style: const TextStyle(fontSize: 14),
                ),
                Text(
                  '${(progress * 100).toInt()}%',
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: Colors.blue,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            _buildVaccineStatus('BCG', true),
            _buildVaccineStatus('OPV', true),
            _buildVaccineStatus('Hexavalent', true),
            _buildVaccineStatus('Rotavirus', true),
            _buildVaccineStatus('Measles', false),
            _buildVaccineStatus('PCV Booster', false),
          ],
        ),
      ),
    );
  }

  Widget _buildVaccineStatus(String vaccine, bool completed) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Icon(
            completed ? Icons.check_circle : Icons.pending,
            color: completed ? Colors.green : Colors.orange,
            size: 16,
          ),
          const SizedBox(width: 8),
          Expanded(child: Text(vaccine)),
          Text(
            completed ? 'Completed' : 'Pending',
            style: TextStyle(
              color: completed ? Colors.green : Colors.orange,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHealthTrendsSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Health Trends',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 16),

        Row(
          children: [
            Expanded(
              child: _buildTrendCard(
                'Doctor Visits',
                '8',
                Icons.medical_services,
                Colors.purple,
                '+2 from last month',
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _buildTrendCard(
                'Medications',
                '5',
                Icons.medication,
                Colors.red,
                'No change',
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: _buildTrendCard(
                'Tests Done',
                '3',
                Icons.bloodtype,
                Colors.teal,
                '+1 from last month',
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _buildTrendCard(
                'Sick Days',
                '2',
                Icons.sick,
                Colors.amber,
                '-3 from last month',
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildTrendCard(
    String title,
    String value,
    IconData icon,
    Color color,
    String trend,
  ) {
    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.1),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(icon, color: color, size: 16),
                ),
                const Spacer(),
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              title,
              style: const TextStyle(fontSize: 12, color: Colors.grey),
            ),
            Text(
              trend,
              style: TextStyle(
                fontSize: 10,
                color: trend.contains('+')
                    ? Colors.green
                    : trend.contains('-')
                    ? Colors.red
                    : Colors.grey,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRecentActivitiesSection() {
    final List<Map<String, dynamic>> activities = [
      {
        'type': 'Vaccination',
        'description': 'Measles vaccine administered',
        'date': 'Today',
        'icon': Icons.vaccines,
        'color': Colors.blue,
      },
      {
        'type': 'Checkup',
        'description': 'Regular growth monitoring',
        'date': '2 days ago',
        'icon': Icons.medical_services,
        'color': Colors.green,
      },
      {
        'type': 'Test',
        'description': 'Blood test results received',
        'date': '1 week ago',
        'icon': Icons.bloodtype,
        'color': Colors.red,
      },
      {
        'type': 'Medication',
        'description': 'Vitamin prescription updated',
        'date': '2 weeks ago',
        'icon': Icons.medication,
        'color': Colors.purple,
      },
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Row(
          children: [
            Text(
              'Recent Activities',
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
        ...activities.map((activity) => _buildActivityCard(activity)).toList(),
      ],
    );
  }

  Widget _buildActivityCard(Map<String, dynamic> activity) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 1,
      child: ListTile(
        leading: Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: activity['color'].withOpacity(0.1),
            shape: BoxShape.circle,
          ),
          child: Icon(activity['icon'], color: activity['color'], size: 20),
        ),
        title: Text(activity['type']),
        subtitle: Text(activity['description']),
        trailing: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              activity['date'],
              style: const TextStyle(fontSize: 12, color: Colors.grey),
            ),
            const Icon(Icons.arrow_forward_ios, size: 12),
          ],
        ),
        onTap: () => _viewActivityDetails(activity),
      ),
    );
  }

  // Action Methods
  void _downloadReport(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Downloading health report...'),
        backgroundColor: Colors.green,
      ),
    );
  }

  void _shareReport(BuildContext context) {
    showModalBottomSheet(
      context: context,
      builder: (context) => _buildShareOptionsSheet(context),
    );
  }

  Widget _buildShareOptionsSheet(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Share Health Report',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          _buildShareOption(
            'Share as PDF',
            Icons.picture_as_pdf,
            Colors.red,
            () => _shareAsPdf(context),
          ),
          _buildShareOption(
            'Share Summary',
            Icons.text_snippet, // Alternative 1
            Colors.blue,
            () => _shareSummary(context),
          ),
          _buildShareOption(
            'Export Data',
            Icons.import_export,
            Colors.green,
            () => _exportData(context),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _buildShareOption(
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

  void _viewActivityDetails(Map<String, dynamic> activity) {
    print('Viewing activity: ${activity['type']}');
  }

  void _shareAsPdf(BuildContext context) {
    Navigator.pop(context);
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Preparing PDF report...')));
  }

  void _shareSummary(BuildContext context) {
    Navigator.pop(context);
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Sharing summary...')));
  }

  void _exportData(BuildContext context) {
    Navigator.pop(context);
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Exporting health data...')));
  }
}

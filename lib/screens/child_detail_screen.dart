import 'package:child_health_tracking/screens/growth_tracking_screen.dart';
import 'package:child_health_tracking/screens/immunization_overview_screen.dart';
import 'package:child_health_tracking/screens/immunization_tracking_screen.dart';
import 'package:child_health_tracking/screens/records_tracking_screen.dart';
import 'package:child_health_tracking/screens/reports_tracking_screen.dart';
import 'package:child_health_tracking/screens/settings_tracking_screen.dart';
import 'package:flutter/material.dart';
import 'appoinmtent_screen.dart';

class ChildDetailScreen extends StatelessWidget {
  final Map<String, dynamic>? childData;

  const ChildDetailScreen({super.key, this.childData});

  @override
  Widget build(BuildContext context) {
    // Debug print to see what we're receiving
    print('ChildDetailScreen childData: $childData');

    // Handle null childData
    if (childData == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Error')),
        body: const Center(child: Text('No child data provided')),
      );
    }

    final Map<String, dynamic> data = childData!;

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
          "${data['name'] ?? 'Child'}'s Profile",
          style: const TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Birth Information at the TOP
            _buildBirthInformationSection(data),
            const SizedBox(height: 24),

            // Basic Info Card
            _buildBasicInfoCard(data),
            const SizedBox(height: 24),

            // Quick Actions Section - This will ALWAYS show
            _buildQuickActionsSection(context, data),

            // Additional padding at the bottom
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  // Basic Info Card
  Widget _buildBasicInfoCard(Map<String, dynamic> data) {
    final String name = data['name']?.toString() ?? 'Unknown';
    final String age = _calculateRealAge(data);
    final String gender = data['gender']?.toString() ?? 'Unknown';
    final String guardianName = data['guardianName']?.toString() ?? 'Unknown';
    final String contactNumber = data['contactNumber']?.toString() ?? 'Unknown';

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.blueAccent.withOpacity(0.1),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.blueAccent.withOpacity(0.3)),
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 40,
            backgroundColor: Colors.blueAccent,
            child: Text(
              name.isNotEmpty ? name[0].toUpperCase() : '?',
              style: const TextStyle(
                color: Colors.white,
                fontSize: 32,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(width: 20),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text('Age: $age', style: const TextStyle(fontSize: 16)),
                Text('Gender: $gender', style: const TextStyle(fontSize: 16)),
                Text(
                  'Guardian: $guardianName',
                  style: const TextStyle(fontSize: 16),
                ),
                Text(
                  'Contact: $contactNumber',
                  style: const TextStyle(fontSize: 16),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Quick Actions Section - Updated with navigation
  Widget _buildQuickActionsSection(
    BuildContext context,
    Map<String, dynamic> childData,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Quick Actions',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),
        const SizedBox(height: 16),
        GridView.count(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisCount: 4,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 0.9,
          children: [
            _buildActionCard(
              context,
              'Immunization',
              Icons.vaccines,
              Colors.blue,
              childData,
            ),
            _buildActionCard(
              context,
              'Growth',
              Icons.auto_graph,
              Colors.green,
              childData,
            ),
            _buildActionCard(
              context,
              'Checkups',
              Icons.medical_services,
              Colors.orange,
              childData,
            ),
            _buildActionCard(
              context,
              'Records',
              Icons.folder_open,
              Colors.purple,
              childData,
            ),
            _buildActionCard(
              context,
              'Appointment',
              Icons.calendar_today,
              Colors.red,
              childData,
            ),
            _buildActionCard(
              context,
              'Reports',
              Icons.bar_chart,
              Colors.teal,
              childData,
            ),
            _buildActionCard(
              context,
              'Settings',
              Icons.settings,
              Colors.grey,
              childData,
            ),
            _buildActionCard(
              context,
              'Help',
              Icons.help,
              Colors.brown,
              childData,
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildActionCard(
    BuildContext context,
    String title,
    IconData icon,
    Color color,
    Map<String, dynamic> childData,
  ) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: () => _handleQuickActionTap(context, title, childData),
        child: Container(
          padding: const EdgeInsets.all(12),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, color: color, size: 24),
              ),
              const SizedBox(height: 8),
              Text(
                title,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _handleQuickActionTap(
    BuildContext context,
    String action,
    Map<String, dynamic> childData,
  ) {
    switch (action) {
      case 'Immunization':
        _navigateToImmunizationScreen(context, childData);
        break;
      case 'Growth':
        _navigateToGrowthScreen(context, childData);
        break;
      case 'Checkups':
        _navigateToCheckupsScreen(context, childData);
        break;
      case 'Records':
        _navigateToRecordsScreen(context, childData);
        break;
      case 'Appointment':
        _navigateToAppointmentScreen(context, childData);
        break;
      case 'Reports':
        _navigateToReportsScreen(context, childData);
        break;
      case 'Settings':
        _navigateToSettingsScreen(context, childData);
        break;
      case 'Help':
        _navigateToHelpScreen(context, childData);
        break;
      default:
        _showComingSoonSnackBar(context, action);
    }
  }

  // Navigation methods for each quick action
  void _navigateToImmunizationScreen(
    BuildContext context,
    Map<String, dynamic> childData,
  ) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ImmunizationTrackingScreen(childData: childData),
      ),
    );
  }

  void _navigateToGrowthScreen(
    BuildContext context,
    Map<String, dynamic> childData,
  ) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => GrowthTrackingScreen(childData: childData),
      ),
    );
  }

  void _navigateToCheckupsScreen(
    BuildContext context,
    Map<String, dynamic> childData,
  ) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => CheckupsScreen(childData: childData),
      ),
    );
  }

  void _navigateToRecordsScreen(
    BuildContext context,
    Map<String, dynamic> childData,
  ) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => RecordsTrackingScreen(childData: childData),
      ),
    );
  }

  void _navigateToAppointmentScreen(
    BuildContext context,
    Map<String, dynamic> childData,
  ) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => AppointmentTrackingScreen(childData: childData),
      ),
    );
    _showComingSoonSnackBar(context, 'Appointments');
  }

  void _navigateToReportsScreen(
    BuildContext context,
    Map<String, dynamic> childData,
  ) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ReportsTrackingScreen(childData: childData),
      ),
    );
  }

  void _navigateToSettingsScreen(
    BuildContext context,
    Map<String, dynamic> childData,
  ) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => SettingsTrackingScreen(childData: childData),
      ),
    );
  }

  void _navigateToHelpScreen(
    BuildContext context,
    Map<String, dynamic> childData,
  ) {
    _showComingSoonSnackBar(context, 'Help');
  }

  void _showComingSoonSnackBar(BuildContext context, String feature) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$feature - Coming Soon!'),
        backgroundColor: Colors.blue,
        duration: const Duration(seconds: 2),
      ),
    );
  }

  // Birth Information Section - MOVED TO TOP
  Widget _buildBirthInformationSection(Map<String, dynamic> data) {
    final List<Widget> infoRows = [];

    // Date of Birth with calculated age
    if (data['dateOfBirth'] != null) {
      try {
        final dateOfBirth = _parseDateOfBirth(data['dateOfBirth']);

        if (dateOfBirth != null) {
          final realAge = _calculateRealAge(data);

          infoRows.add(
            _buildInfoRow(
              Icons.calendar_today,
              'Date of Birth',
              '${dateOfBirth.day}/${dateOfBirth.month}/${dateOfBirth.year}',
            ),
          );

          infoRows.add(_buildInfoRow(Icons.child_care, 'Current Age', realAge));
        }
      } catch (e) {
        print('Error parsing date: $e');
      }
    }

    // Birth Weight
    if (data['birthWeight'] != null) {
      final birthWeight = data['birthWeight'];
      infoRows.add(
        _buildInfoRow(Icons.monitor_weight, 'Birth Weight', '$birthWeight kg'),
      );
    }

    // Birth Length
    if (data['birthLength'] != null) {
      final birthLength = data['birthLength'];
      infoRows.add(
        _buildInfoRow(Icons.straighten, 'Birth Length', '$birthLength cm'),
      );
    }

    if (infoRows.isEmpty) {
      return const SizedBox(); // Return empty if no birth info
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Birth Information',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.green[50],
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(children: infoRows),
        ),
      ],
    );
  }

  // Helper methods
  String _calculateRealAge(Map<String, dynamic> data) {
    try {
      // Try multiple possible date fields
      final dateOfBirth =
          _parseDateOfBirth(data['dateOfBirth']) ??
          _parseDateOfBirth(data['birthDate']) ??
          _parseDateOfBirth(data['dob']);

      if (dateOfBirth == null) {
        return 'Unknown age';
      }

      final now = DateTime.now();

      // Calculate the difference
      int years = now.year - dateOfBirth.year;
      int months = now.month - dateOfBirth.month;
      int days = now.day - dateOfBirth.day;

      // Adjust for negative months/days
      if (days < 0) {
        months--;
        // Get the number of days in the previous month
        final lastMonth = DateTime(now.year, now.month - 1, 0);
        days += lastMonth.day;
      }

      if (months < 0) {
        years--;
        months += 12;
      }

      if (years > 0) {
        return '$years ${years == 1 ? 'year' : 'years'}';
      } else if (months > 0) {
        return '$months ${months == 1 ? 'month' : 'months'}';
      } else {
        return '$days ${days == 1 ? 'day' : 'days'}';
      }
    } catch (e) {
      print('Error calculating age: $e');
      print('Date of birth data: ${data['dateOfBirth']}');
      return 'Unknown age';
    }
  }

  DateTime? _parseDateOfBirth(dynamic dateData) {
    if (dateData == null) return null;

    try {
      if (dateData is DateTime) {
        return dateData;
      } else if (dateData is String) {
        // Try different date formats
        if (dateData.contains('/')) {
          // Handle "23/10/2024" format
          final parts = dateData.split('/');
          if (parts.length == 3) {
            final day = int.parse(parts[0]);
            final month = int.parse(parts[1]);
            final year = int.parse(parts[2]);
            return DateTime(year, month, day);
          }
        } else {
          // Try standard DateTime parse
          return DateTime.parse(dateData);
        }
      }
    } catch (e) {
      print('Error parsing date of birth: $e');
    }

    return null;
  }

  Widget _buildInfoRow(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Icon(icon, color: Colors.green[700]),
          const SizedBox(width: 12),
          Text('$label: ', style: const TextStyle(fontWeight: FontWeight.w500)),
          Flexible(child: Text(value)),
        ],
      ),
    );
  }
}

// Updated CheckupsScreen class with Additional Health Notes (only here)
class CheckupsScreen extends StatelessWidget {
  final Map<String, dynamic> childData;

  const CheckupsScreen({super.key, required this.childData});

  @override
  Widget build(BuildContext context) {
    final List<String> conditions = _getStringList(
      childData['healthConditions'],
    );
    final List<String> allergies = _getStringList(childData['allergies']);
    final String additionalNotes =
        childData['additionalNotes']?.toString() ?? '';

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.blue, size: 28),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          "${childData['name'] ?? 'Child'} - Checkups",
          style: const TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Medical Conditions in Checkups
            const Text(
              'Medical Conditions',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            if (conditions.isNotEmpty) ...[
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.red[50],
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  children: conditions
                      .map(
                        (condition) => ListTile(
                          leading: const Icon(
                            Icons.medical_services,
                            color: Colors.red,
                          ),
                          title: Text(condition),
                          trailing: const Icon(
                            Icons.arrow_forward_ios,
                            size: 16,
                          ),
                        ),
                      )
                      .toList(),
                ),
              ),
            ] else ...[
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.grey[100],
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Row(
                  children: [
                    Icon(Icons.check_circle, color: Colors.green),
                    SizedBox(width: 12),
                    Text("No medical conditions reported"),
                  ],
                ),
              ),
            ],
            const SizedBox(height: 24),

            // Allergies in Checkups
            const Text(
              'Allergies',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            if (allergies.isNotEmpty) ...[
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.orange[50],
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  children: allergies
                      .map(
                        (allergy) => ListTile(
                          leading: const Icon(
                            Icons.warning,
                            color: Colors.orange,
                          ),
                          title: Text(allergy),
                          trailing: const Icon(
                            Icons.arrow_forward_ios,
                            size: 16,
                          ),
                        ),
                      )
                      .toList(),
                ),
              ),
            ] else ...[
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.grey[100],
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Row(
                  children: [
                    Icon(Icons.check_circle, color: Colors.green),
                    SizedBox(width: 12),
                    Text("No allergies reported"),
                  ],
                ),
              ),
            ],
            const SizedBox(height: 24),

            // Additional Health Notes in Checkups (ONLY APPEARS HERE)
            const Text(
              'Additional Health Notes',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            if (additionalNotes.isNotEmpty) ...[
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.blue[50],
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Row(
                      children: [
                        Icon(Icons.note, color: Colors.blue, size: 24),
                        SizedBox(width: 8),
                        Text(
                          'Important Notes',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Text(
                      additionalNotes,
                      style: const TextStyle(
                        fontSize: 16,
                        height: 1.5,
                        color: Colors.black87,
                      ),
                    ),
                  ],
                ),
              ),
            ] else ...[
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.grey[100],
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Row(
                  children: [
                    Icon(Icons.note_add, color: Colors.grey),
                    SizedBox(width: 12),
                    Text("No additional health notes"),
                  ],
                ),
              ),
            ],
            const SizedBox(height: 24),

            // Upcoming Checkups
            const Text(
              'Upcoming Checkups',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.purple[50],
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Column(
                children: [
                  ListTile(
                    leading: Icon(Icons.calendar_today, color: Colors.purple),
                    title: Text('Next Vaccination'),
                    subtitle: Text('15 December 2024'),
                    trailing: Icon(Icons.arrow_forward_ios, size: 16),
                  ),
                  ListTile(
                    leading: Icon(Icons.medical_services, color: Colors.green),
                    title: Text('Regular Checkup'),
                    subtitle: Text('20 January 2025'),
                    trailing: Icon(Icons.arrow_forward_ios, size: 16),
                  ),
                ],
              ),
            ),

            // Add some bottom padding
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  List<String> _getStringList(dynamic list) {
    if (list is List) {
      return list
          .whereType<String>()
          .where((e) => e.isNotEmpty && e != 'None')
          .toList();
    }
    return [];
  }
}

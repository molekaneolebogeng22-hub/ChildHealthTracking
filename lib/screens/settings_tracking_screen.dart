import 'package:flutter/material.dart';

class SettingsTrackingScreen extends StatefulWidget {
  final Map<String, dynamic> childData;

  const SettingsTrackingScreen({super.key, required this.childData});

  @override
  State<SettingsTrackingScreen> createState() => _SettingsTrackingScreenState();
}

class _SettingsTrackingScreenState extends State<SettingsTrackingScreen> {
  // Notification Settings State
  bool vaccinationReminders = true;
  bool growthMilestones = true;
  bool appointmentReminders = false;
  bool healthTips = true;

  // Privacy Settings State
  bool dataSharingEnabled = true;
  bool cloudBackupEnabled = false;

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
          "${widget.childData['name'] ?? 'Child'} - Settings",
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
            // Profile Settings
            _buildProfileSettingsSection(),
            const SizedBox(height: 24),

            // Notification Settings
            _buildNotificationSettingsSection(),
            const SizedBox(height: 24),

            // Privacy & Security
            _buildPrivacySecuritySection(),
            const SizedBox(height: 24),

            // Data Management
            _buildDataManagementSection(),
            const SizedBox(height: 24),

            // Support
            _buildSupportSection(),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileSettingsSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Profile Settings',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 16),
        Card(
          elevation: 2,
          child: Column(
            children: [
              _buildSettingsItem(
                'Edit Child Profile',
                Icons.edit,
                Colors.blue,
                () => _editChildProfile(context),
              ),
              _buildDivider(),
              _buildSettingsItem(
                'Change Profile Photo',
                Icons.camera_alt,
                Colors.green,
                () => _changeProfilePhoto(context),
              ),
              _buildDivider(),
              _buildSettingsItem(
                'Update Medical Information',
                Icons.medical_information,
                Colors.red,
                () => _updateMedicalInfo(context),
              ),
              _buildDivider(),
              _buildSettingsItem(
                'Manage Guardians',
                Icons.family_restroom,
                Colors.purple,
                () => _manageGuardians(context),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildNotificationSettingsSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Notifications',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 16),
        Card(
          elevation: 2,
          child: Column(
            children: [
              _buildSwitchSetting(
                'Vaccination Reminders',
                'Get notified about upcoming vaccinations',
                Icons.vaccines,
                Colors.blue,
                vaccinationReminders,
                (value) => _toggleVaccinationReminders(value),
              ),
              _buildDivider(),
              _buildSwitchSetting(
                'Growth Milestones',
                'Notifications for growth achievements',
                Icons.auto_graph,
                Colors.green,
                growthMilestones,
                (value) => _toggleGrowthMilestones(value),
              ),
              _buildDivider(),
              _buildSwitchSetting(
                'Appointment Reminders',
                'Reminders for doctor appointments',
                Icons.calendar_today,
                Colors.orange,
                appointmentReminders,
                (value) => _toggleAppointmentReminders(value),
              ),
              _buildDivider(),
              _buildSwitchSetting(
                'Health Tips',
                'Weekly health and parenting tips',
                Icons.health_and_safety,
                Colors.red,
                healthTips,
                (value) => _toggleHealthTips(value),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildPrivacySecuritySection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Privacy & Security',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 16),
        Card(
          elevation: 2,
          child: Column(
            children: [
              _buildSettingsItem(
                'Privacy Settings',
                Icons.privacy_tip,
                Colors.blue,
                () => _openPrivacySettings(context),
              ),
              _buildDivider(),
              _buildSwitchSetting(
                'Data Sharing',
                'Share anonymized data for research',
                Icons.share,
                Colors.green,
                dataSharingEnabled,
                (value) => _toggleDataSharing(value),
              ),
              _buildDivider(),
              _buildSwitchSetting(
                'Cloud Backup',
                'Automatically backup data to cloud',
                Icons.backup,
                Colors.orange,
                cloudBackupEnabled,
                (value) => _toggleCloudBackup(value),
              ),
              _buildDivider(),
              _buildSettingsItem(
                'Change PIN',
                Icons.lock,
                Colors.red,
                () => _changePin(context),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildDataManagementSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Data Management',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 16),
        Card(
          elevation: 2,
          child: Column(
            children: [
              _buildSettingsItem(
                'Export Health Data',
                Icons.import_export,
                Colors.blue,
                () => _exportHealthData(context),
              ),
              _buildDivider(),
              _buildSettingsItem(
                'Backup to Cloud',
                Icons.cloud_upload,
                Colors.green,
                () => _backupToCloud(context),
              ),
              _buildDivider(),
              _buildSettingsItem(
                'Clear Cache',
                Icons.cleaning_services,
                Colors.orange,
                () => _clearCache(context),
              ),
              _buildDivider(),
              _buildSettingsItem(
                'Delete Account',
                Icons.delete_forever,
                Colors.red,
                () => _deleteAccount(context),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildSupportSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Support',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 16),
        Card(
          elevation: 2,
          child: Column(
            children: [
              _buildSettingsItem(
                'Help & FAQ',
                Icons.help,
                Colors.blue,
                () => _openHelp(context),
              ),
              _buildDivider(),
              _buildSettingsItem(
                'Contact Support',
                Icons.support_agent,
                Colors.green,
                () => _contactSupport(context),
              ),
              _buildDivider(),
              _buildSettingsItem(
                'Rate App',
                Icons.star,
                Colors.orange,
                () => _rateApp(context),
              ),
              _buildDivider(),
              _buildSettingsItem(
                'About',
                Icons.info,
                Colors.purple,
                () => _openAbout(context),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildSettingsItem(
    String title,
    IconData icon,
    Color color,
    VoidCallback onTap,
  ) {
    return ListTile(
      leading: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          shape: BoxShape.circle,
        ),
        child: Icon(icon, color: color, size: 20),
      ),
      title: Text(
        title,
        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
      ),
      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      onTap: onTap,
    );
  }

  Widget _buildSwitchSetting(
    String title,
    String subtitle,
    IconData icon,
    Color color,
    bool value,
    Function(bool) onChanged,
  ) {
    return ListTile(
      leading: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          shape: BoxShape.circle,
        ),
        child: Icon(icon, color: color, size: 20),
      ),
      title: Text(
        title,
        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
      ),
      subtitle: Text(
        subtitle,
        style: const TextStyle(fontSize: 12, color: Colors.grey),
      ),
      trailing: Switch(value: value, onChanged: onChanged, activeColor: color),
    );
  }

  Widget _buildDivider() {
    return const Divider(height: 1, indent: 60);
  }

  // Action Methods - Profile Settings
  void _editChildProfile(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Edit Profile'),
        content: const Text(
          'This would open the child profile editing screen.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  void _changeProfilePhoto(BuildContext context) {
    showModalBottomSheet(
      context: context,
      builder: (context) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.photo_library),
              title: const Text('Choose from Gallery'),
              onTap: () {
                Navigator.pop(context);
                _showSnackBar(context, 'Opening photo gallery...');
              },
            ),
            ListTile(
              leading: const Icon(Icons.camera_alt),
              title: const Text('Take Photo'),
              onTap: () {
                Navigator.pop(context);
                _showSnackBar(context, 'Opening camera...');
              },
            ),
          ],
        ),
      ),
    );
  }

  void _updateMedicalInfo(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => _buildMedicalInfoScreen()),
    );
  }

  Widget _buildMedicalInfoScreen() {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Update Medical Information'),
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
          children: [
            _buildMedicalInfoField('Medical Conditions', 'Asthma, Allergies'),
            _buildMedicalInfoField('Allergies', 'Peanuts, Penicillin'),
            _buildMedicalInfoField('Current Medications', 'Vitamin D, Iron'),
            _buildMedicalInfoField('Blood Type', 'O+'),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
                _showSnackBar(context, 'Medical information updated!');
              },
              child: const Text('Save Changes'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMedicalInfoField(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: TextFormField(
        initialValue: value,
        decoration: InputDecoration(
          labelText: label,
          border: const OutlineInputBorder(),
        ),
      ),
    );
  }

  void _manageGuardians(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Manage Guardians'),
        content: SizedBox(
          width: double.maxFinite,
          child: ListView(
            shrinkWrap: true,
            children: [
              _buildGuardianItem('Sarah Wilson (Mother)', true),
              _buildGuardianItem('John Wilson (Father)', true),
              _buildGuardianItem('Emily Wilson (Grandmother)', false),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              _showSnackBar(context, 'Guardian management opened');
            },
            child: const Text('Add Guardian'),
          ),
        ],
      ),
    );
  }

  Widget _buildGuardianItem(String name, bool isPrimary) {
    return ListTile(
      title: Text(name),
      subtitle: isPrimary ? const Text('Primary Guardian') : null,
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (!isPrimary)
            IconButton(
              icon: const Icon(Icons.delete, color: Colors.red),
              onPressed: () {},
            ),
          IconButton(icon: const Icon(Icons.edit), onPressed: () {}),
        ],
      ),
    );
  }

  // Action Methods - Notification Settings
  void _toggleVaccinationReminders(bool value) {
    setState(() {
      vaccinationReminders = value;
    });
    _showSnackBar(
      context,
      'Vaccination reminders ${value ? 'enabled' : 'disabled'}',
    );
  }

  void _toggleGrowthMilestones(bool value) {
    setState(() {
      growthMilestones = value;
    });
    _showSnackBar(
      context,
      'Growth milestones ${value ? 'enabled' : 'disabled'}',
    );
  }

  void _toggleAppointmentReminders(bool value) {
    setState(() {
      appointmentReminders = value;
    });
    _showSnackBar(
      context,
      'Appointment reminders ${value ? 'enabled' : 'disabled'}',
    );
  }

  void _toggleHealthTips(bool value) {
    setState(() {
      healthTips = value;
    });
    _showSnackBar(context, 'Health tips ${value ? 'enabled' : 'disabled'}');
  }

  // Action Methods - Privacy & Security
  void _openPrivacySettings(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Privacy Settings'),
        content: const Text(
          'Configure your privacy preferences and data sharing options.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  void _toggleDataSharing(bool value) {
    setState(() {
      dataSharingEnabled = value;
    });
    _showSnackBar(context, 'Data sharing ${value ? 'enabled' : 'disabled'}');
  }

  void _toggleCloudBackup(bool value) {
    setState(() {
      cloudBackupEnabled = value;
    });
    _showSnackBar(context, 'Cloud backup ${value ? 'enabled' : 'disabled'}');
  }

  void _changePin(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Change PIN'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextFormField(
              decoration: const InputDecoration(
                labelText: 'Current PIN',
                border: OutlineInputBorder(),
              ),
              obscureText: true,
            ),
            const SizedBox(height: 12),
            TextFormField(
              decoration: const InputDecoration(
                labelText: 'New PIN',
                border: OutlineInputBorder(),
              ),
              obscureText: true,
            ),
            const SizedBox(height: 12),
            TextFormField(
              decoration: const InputDecoration(
                labelText: 'Confirm New PIN',
                border: OutlineInputBorder(),
              ),
              obscureText: true,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              _showSnackBar(context, 'PIN changed successfully');
            },
            child: const Text('Change PIN'),
          ),
        ],
      ),
    );
  }

  // Action Methods - Data Management
  void _exportHealthData(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Export Health Data'),
        content: const Text(
          'Your health data will be exported as a PDF document.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              _showSnackBar(context, 'Health data exported successfully!');
            },
            child: const Text('Export'),
          ),
        ],
      ),
    );
  }

  void _backupToCloud(BuildContext context) {
    _showSnackBar(context, 'Starting cloud backup...');
    // Simulate backup process
    Future.delayed(const Duration(seconds: 2), () {
      _showSnackBar(context, 'Cloud backup completed!');
    });
  }

  void _clearCache(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Clear Cache'),
        content: const Text(
          'This will clear all cached data. This action cannot be undone.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              _showSnackBar(context, 'Cache cleared successfully');
            },
            child: const Text('Clear Cache'),
          ),
        ],
      ),
    );
  }

  void _deleteAccount(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Account'),
        content: const Text(
          'This will permanently delete all data associated with this child profile. This action cannot be undone.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              _showSnackBar(context, 'Account deletion scheduled');
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            child: const Text('Delete Account'),
          ),
        ],
      ),
    );
  }

  // Action Methods - Support
  void _openHelp(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => Scaffold(
          appBar: AppBar(title: const Text('Help & FAQ')),
          body: const SingleChildScrollView(
            padding: EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Frequently Asked Questions',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 16),
                Text('Q: How do I add a new vaccination record?'),
                Text('A: Go to Immunization tab and tap the + button.'),
                SizedBox(height: 16),
                Text('Q: Can I export my child\'s growth data?'),
                Text('A: Yes, use the Export feature in Data Management.'),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _contactSupport(BuildContext context) {
    showModalBottomSheet(
      context: context,
      builder: (context) => Container(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'Contact Support',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            ListTile(
              leading: const Icon(Icons.email),
              title: const Text('Email Support'),
              subtitle: const Text('support@childhealth.com'),
              onTap: () => _launchEmail(context),
            ),
            ListTile(
              leading: const Icon(Icons.phone),
              title: const Text('Call Support'),
              subtitle: const Text('+1 (555) 123-HELP'),
              onTap: () => _launchPhone(context),
            ),
            ListTile(
              leading: const Icon(Icons.chat),
              title: const Text('Live Chat'),
              subtitle: const Text('Available 24/7'),
              onTap: () => _launchChat(context),
            ),
          ],
        ),
      ),
    );
  }

  void _rateApp(BuildContext context) {
    _showSnackBar(context, 'Redirecting to app store...');
  }

  void _openAbout(BuildContext context) {
    showAboutDialog(
      context: context,
      applicationName: 'Child Health Tracking',
      applicationVersion: '1.0.0',
      applicationIcon: const Icon(Icons.child_care, size: 50),
      children: [
        const Text('A comprehensive child health monitoring application.'),
        const SizedBox(height: 16),
        const Text('Developed with ❤️ for parents and caregivers.'),
      ],
    );
  }

  // Helper Methods
  void _showSnackBar(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), duration: const Duration(seconds: 2)),
    );
  }

  void _launchEmail(BuildContext context) {
    Navigator.pop(context);
    _showSnackBar(context, 'Opening email client...');
  }

  void _launchPhone(BuildContext context) {
    Navigator.pop(context);
    _showSnackBar(context, 'Opening phone dialer...');
  }

  void _launchChat(BuildContext context) {
    Navigator.pop(context);
    _showSnackBar(context, 'Opening live chat...');
  }
}

import 'package:child_health_tracking/screens/child_detail_screen.dart';
import 'package:child_health_tracking/screens/child_registration_screen.dart';
import 'package:child_health_tracking/screens/setting_screen.dart';
import 'package:child_health_tracking/screens/educational_guides_screen.dart';
import 'package:child_health_tracking/screens/profile_settings_screen.dart';
import 'package:child_health_tracking/services/auth_state.dart';
import 'package:child_health_tracking/services/image_service.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'dart:io';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;

  final Color primaryBlue = const Color(0xFF4A90E2);
  final Color lightBlue = const Color(0xFFE3F2FD);
  final Color accentMint = const Color(0xFFA8E6CF);
  final Color textDark = const Color(0xFF2C3E50);
  final Color textLight = const Color(0xFF7F8C8D);

  List<Map<String, dynamic>> children = [];
  String? _profileImagePath;

  @override
  void initState() {
    super.initState();
    _loadProfileImage();
  }

  void _loadProfileImage() async {
    final imageService = ImageService();
    final imagePath = await imageService.getProfileImage();
    if (mounted) {
      setState(() {
        _profileImagePath = imagePath;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final authState = Provider.of<AuthState>(context);
    final currentUser = authState.currentUser;

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      appBar: _buildAppBar(currentUser),
      body: children.isEmpty
          ? _buildWelcomeScreen(currentUser)
          : _buildDashboard(currentUser),
      floatingActionButton: children.isNotEmpty
          ? FloatingActionButton(
              onPressed: _navigateToAddChild,
              backgroundColor: primaryBlue,
              child: const Icon(Icons.add, color: Colors.white, size: 28),
            )
          : null,
      bottomNavigationBar: _buildBottomNavigationBar(),
    );
  }

  PreferredSizeWidget _buildAppBar(dynamic user) {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 0,
      title: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [primaryBlue, primaryBlue.withOpacity(0.7)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Center(
              child: Text(
                'HC',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Text(
            'HealthChild',
            style: TextStyle(
              color: textDark,
              fontWeight: FontWeight.bold,
              fontSize: 22,
            ),
          ),
        ],
      ),
      actions: [
        // Profile Icon - Now clickable with profile picture
        GestureDetector(
          onTap: _navigateToProfileSettings,
          child: Container(
            width: 38,
            height: 38,
            margin: const EdgeInsets.only(right: 8),
            decoration: BoxDecoration(
              color: _profileImagePath != null ? Colors.transparent : lightBlue,
              shape: BoxShape.circle,
            ),
            child: _profileImagePath != null
                ? CircleAvatar(
                    backgroundImage: FileImage(File(_profileImagePath!)),
                    radius: 19,
                  )
                : Center(
                    child: Text(
                      user?.email?.substring(0, 1).toUpperCase() ?? 'U',
                      style: TextStyle(
                        color: primaryBlue,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
          ),
        ),
        PopupMenuButton<String>(
          offset: const Offset(0, 50),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          icon: Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              color: lightBlue.withOpacity(0.7),
              shape: BoxShape.circle,
            ),
            child: Icon(Icons.more_vert, color: primaryBlue, size: 20),
          ),
          onSelected: (value) {
            if (value == 'logout') {
              _logout(context);
            } else if (value == 'settings') {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const SettingsScreen()),
              );
            } else if (value == 'profile') {
              _navigateToProfileSettings();
            }
          },
          itemBuilder: (BuildContext context) => [
            PopupMenuItem<String>(
              value: 'profile',
              child: Row(
                children: [
                  Icon(Icons.person_outline, color: primaryBlue, size: 22),
                  const SizedBox(width: 12),
                  const Text('Profile', style: TextStyle(fontSize: 15)),
                ],
              ),
            ),
            PopupMenuItem<String>(
              value: 'settings',
              child: Row(
                children: [
                  Icon(Icons.settings_outlined, color: primaryBlue, size: 22),
                  const SizedBox(width: 12),
                  const Text('Settings', style: TextStyle(fontSize: 15)),
                ],
              ),
            ),
            const PopupMenuDivider(),
            PopupMenuItem<String>(
              value: 'logout',
              child: Row(
                children: [
                  const Icon(Icons.logout, color: Colors.red, size: 22),
                  const SizedBox(width: 12),
                  const Text('Logout', style: TextStyle(fontSize: 15)),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(width: 8),
      ],
    );
  }

  /// WELCOME SCREEN
  Widget _buildWelcomeScreen(user) {
    final userName = user?.email?.split('@').first ?? 'User';

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [primaryBlue, accentMint],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.child_care,
                size: 60,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 32),
            Text(
              'Welcome, $userName!',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: textDark,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              'Start tracking your child\'s health journey\nby adding their profile',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 16, color: textLight, height: 1.5),
            ),
            const SizedBox(height: 48),
            ElevatedButton.icon(
              onPressed: _navigateToAddChild,
              style: ElevatedButton.styleFrom(
                backgroundColor: primaryBlue,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                  horizontal: 32,
                  vertical: 16,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                elevation: 2,
              ),
              icon: const Icon(Icons.add_circle_outline, size: 24),
              label: const Text(
                'Add Your First Child',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// DASHBOARD
  Widget _buildDashboard(dynamic user) {
    final userName = user?.email?.split('@').first ?? 'User';

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header Section
          _buildHeaderSection(userName),
          const SizedBox(height: 24),

          // My Children Section
          _buildChildrenSection(),
          const SizedBox(height: 24),

          // Educational Guides Section
          _buildEducationalGuidesSection(),
          const SizedBox(height: 80),
        ],
      ),
    );
  }

  Widget _buildHeaderSection(String userName) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Good Morning, $userName! 👋',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: textDark,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'Here\'s your health dashboard',
          style: TextStyle(fontSize: 15, color: textLight),
        ),
      ],
    );
  }

  Widget _buildChildrenSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'My Children',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: textDark,
          ),
        ),
        const SizedBox(height: 12),
        ...children.map((child) => _buildChildCard(child)),
      ],
    );
  }

  Widget _buildChildCard(Map<String, dynamic> child) {
    final String calculatedAge = _calculateRealAge(child);

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: () {
            _navigateToChildDetail(child);
          },
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                // Child profile picture or default icon
                Container(
                  width: 56,
                  height: 56,
                  decoration: BoxDecoration(
                    color: lightBlue,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: child['profileImage'] != null
                      ? ClipRRect(
                          borderRadius: BorderRadius.circular(14),
                          child: Image.file(
                            File(child['profileImage']),
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) {
                              return Icon(
                                Icons.child_care,
                                color: primaryBlue,
                                size: 28,
                              );
                            },
                          ),
                        )
                      : Icon(Icons.child_care, color: primaryBlue, size: 28),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        child['name'] ?? 'Unknown',
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.w600,
                          color: textDark,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '$calculatedAge • ${child['gender'] ?? 'Unknown'}',
                        style: TextStyle(fontSize: 14, color: textLight),
                      ),
                    ],
                  ),
                ),
                Icon(Icons.arrow_forward_ios, size: 16, color: textLight),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// EDUCATIONAL GUIDES SECTION
  Widget _buildEducationalGuidesSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Educational Guides',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: textDark,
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
            _buildEducationalGuideCard(
              'Immunization\nGuide',
              Icons.vaccines,
              Colors.blue,
              _navigateToImmunizationGuide,
            ),
            _buildEducationalGuideCard(
              'Growth\nStandards',
              Icons.auto_graph,
              Colors.green,
              _navigateToGrowthStandards,
            ),
            _buildEducationalGuideCard(
              'Checkups\nSchedule',
              Icons.medical_services,
              Colors.orange,
              _navigateToCheckupsSchedule,
            ),
            _buildEducationalGuideCard(
              'Records\nKeeping',
              Icons.folder_open,
              Colors.purple,
              _navigateToRecordsKeeping,
            ),
            _buildEducationalGuideCard(
              'Appointment\nGuide',
              Icons.calendar_today,
              Colors.red,
              _navigateToAppointmentGuide,
            ),
            _buildEducationalGuideCard(
              'Health\nReports',
              Icons.bar_chart,
              Colors.teal,
              _navigateToHealthReports,
            ),
            _buildEducationalGuideCard(
              'Settings\nGuide',
              Icons.settings,
              Colors.grey,
              _navigateToSettingsGuide,
            ),
            _buildEducationalGuideCard(
              'Help &\nSupport',
              Icons.help,
              Colors.brown,
              _navigateToHelpSupport,
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildEducationalGuideCard(
    String title,
    IconData icon,
    Color color,
    VoidCallback onTap,
  ) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: onTap,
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

  Widget _buildBottomNavigationBar() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) {
          if (index == 3) {
            // Profile tab
            _navigateToProfileSettings();
          } else {
            setState(() => _selectedIndex = index);
          }
        },
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.white,
        selectedItemColor: primaryBlue,
        unselectedItemColor: textLight,
        selectedLabelStyle: const TextStyle(fontWeight: FontWeight.w600),
        elevation: 0,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.calendar_today_outlined),
            activeIcon: Icon(Icons.calendar_today),
            label: 'Calendar',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.bar_chart_outlined),
            activeIcon: Icon(Icons.bar_chart),
            label: 'Reports',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            activeIcon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }

  // Navigation Methods
  void _navigateToProfileSettings() async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) =>
            ProfileSettingsScreen(profileImageUrl: _profileImagePath),
      ),
    );

    // Reload profile image when returning from profile settings
    if (result == true && mounted) {
      _loadProfileImage();
    }
  }

  void _navigateToImmunizationGuide() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const ImmunizationGuideScreen()),
    );
  }

  void _navigateToGrowthStandards() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const GrowthStandardsScreen()),
    );
  }

  void _navigateToCheckupsSchedule() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const CheckupsScheduleScreen()),
    );
  }

  void _navigateToRecordsKeeping() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const RecordsKeepingScreen()),
    );
  }

  void _navigateToAppointmentGuide() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const AppointmentGuideScreen()),
    );
  }

  void _navigateToHealthReports() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const HealthReportsScreen()),
    );
  }

  void _navigateToSettingsGuide() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const SettingsGuideScreen()),
    );
  }

  void _navigateToHelpSupport() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const HelpSupportScreen()),
    );
  }

  void _navigateToChildDetail(Map<String, dynamic> child) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ChildDetailScreen(childData: child),
      ),
    );
  }

  void _navigateToAddChild() async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const ChildRegistrationScreen()),
    );

    if (result != null && result is Map<String, dynamic>) {
      setState(() {
        children.add(result);
      });

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('${result['name']} has been added successfully!'),
            backgroundColor: Colors.green,
          ),
        );
      }
    }
  }

  /// DATE PARSING METHOD
  DateTime? _parseDateOfBirth(dynamic dateData) {
    if (dateData == null) {
      debugPrint('⚠️ Date of birth is null');
      return null;
    }

    try {
      debugPrint(
        '📅 Parsing date data: $dateData (Type: ${dateData.runtimeType})',
      );

      // Handle DateTime objects
      if (dateData is DateTime) {
        debugPrint('✅ Date is already DateTime: $dateData');
        return dateData;
      }

      // Handle String formats
      if (dateData is String) {
        final trimmedDate = dateData.trim();

        // Handle "DD/MM/YYYY" format (e.g., "23/10/2024")
        if (trimmedDate.contains('/')) {
          final parts = trimmedDate.split('/');
          if (parts.length == 3) {
            final day = int.tryParse(parts[0].trim());
            final month = int.tryParse(parts[1].trim());
            final year = int.tryParse(parts[2].trim());

            debugPrint(
              '📊 Parsed parts - Day: $day, Month: $month, Year: $year',
            );

            if (day != null && month != null && year != null) {
              // Validate date components
              if (year > 1900 &&
                  year <= DateTime.now().year + 1 &&
                  month >= 1 &&
                  month <= 12 &&
                  day >= 1 &&
                  day <= 31) {
                try {
                  final parsedDate = DateTime(year, month, day);
                  debugPrint(
                    '✅ Successfully parsed DD/MM/YYYY date: $parsedDate',
                  );
                  return parsedDate;
                } catch (e) {
                  debugPrint('❌ Invalid date values: $e');
                }
              } else {
                debugPrint('❌ Date validation failed - out of range');
              }
            }
          }
        }
        // Handle "YYYY-MM-DD" format (ISO 8601)
        else if (trimmedDate.contains('-')) {
          try {
            final parsedDate = DateTime.parse(trimmedDate);
            debugPrint('✅ Parsed ISO format date: $parsedDate');
            return parsedDate;
          } catch (e) {
            debugPrint('❌ Failed to parse ISO date: $e');
          }
        }
        // Try generic DateTime.tryParse for other formats
        else {
          final parsedDate = DateTime.tryParse(trimmedDate);
          if (parsedDate != null) {
            debugPrint(
              '✅ Successfully parsed generic date format: $parsedDate',
            );
            return parsedDate;
          }
        }
      }

      // Handle Map (Firestore Timestamp or similar)
      if (dateData is Map) {
        debugPrint('📦 Date data is a Map: $dateData');

        // Firestore Timestamp format
        if (dateData.containsKey('seconds')) {
          final seconds = dateData['seconds'];
          if (seconds != null) {
            try {
              final parsedDate = DateTime.fromMillisecondsSinceEpoch(
                (seconds is int ? seconds : int.parse(seconds.toString())) *
                    1000,
              );
              debugPrint('✅ Parsed from Firestore timestamp: $parsedDate');
              return parsedDate;
            } catch (e) {
              debugPrint('❌ Failed to parse Firestore timestamp: $e');
            }
          }
        }

        // Handle Map with date components
        if (dateData.containsKey('year') &&
            dateData.containsKey('month') &&
            dateData.containsKey('day')) {
          try {
            final year = int.parse(dateData['year'].toString());
            final month = int.parse(dateData['month'].toString());
            final day = int.parse(dateData['day'].toString());
            final parsedDate = DateTime(year, month, day);
            debugPrint('✅ Parsed from Map components: $parsedDate');
            return parsedDate;
          } catch (e) {
            debugPrint('❌ Failed to parse Map components: $e');
          }
        }
      }

      // Handle int (milliseconds since epoch)
      if (dateData is int) {
        try {
          final parsedDate = DateTime.fromMillisecondsSinceEpoch(dateData);
          debugPrint('✅ Parsed from milliseconds: $parsedDate');
          return parsedDate;
        } catch (e) {
          debugPrint('❌ Failed to parse milliseconds: $e');
        }
      }
    } catch (e, stackTrace) {
      debugPrint('❌ Error parsing date of birth: $e');
      debugPrint('Raw date data: $dateData');
      debugPrint('Stack trace: $stackTrace');
    }

    debugPrint('❌ Failed to parse date, returning null');
    return null;
  }

  /// AGE CALCULATION METHOD
  String _calculateRealAge(Map<String, dynamic> data) {
    try {
      debugPrint('\n🔍 ========== AGE CALCULATION START ==========');
      debugPrint('Child data: $data');

      final dateOfBirth = _parseDateOfBirth(data['dateOfBirth']);

      if (dateOfBirth == null) {
        debugPrint(
          '❌ Date of birth is null after parsing - returning "Unknown age"',
        );
        debugPrint('🔍 ========== AGE CALCULATION END ==========\n');
        return 'Unknown age';
      }

      final now = DateTime.now();
      debugPrint('📅 Current date: $now');
      debugPrint('🎂 Date of birth: $dateOfBirth');

      // Check if date is in the future
      if (dateOfBirth.isAfter(now)) {
        debugPrint('⚠️ Date of birth is in the future!');
        debugPrint('🔍 ========== AGE CALCULATION END ==========\n');
        return 'Invalid date';
      }

      // Calculate the difference
      int years = now.year - dateOfBirth.year;
      int months = now.month - dateOfBirth.month;
      int days = now.day - dateOfBirth.day;

      debugPrint('📊 Initial calculation:');
      debugPrint('   Years: $years, Months: $months, Days: $days');

      // Adjust for negative days
      if (days < 0) {
        months--;
        // Get the number of days in the previous month
        final previousMonth = DateTime(now.year, now.month, 0);
        days += previousMonth.day;
        debugPrint(
          '📊 Adjusted for negative days: Days now = $days, Months now = $months',
        );
      }

      // Adjust for negative months
      if (months < 0) {
        years--;
        months += 12;
        debugPrint(
          '📊 Adjusted for negative months: Months now = $months, Years now = $years',
        );
      }

      debugPrint('📊 Final calculation:');
      debugPrint('   Years: $years, Months: $months, Days: $days');

      // Return appropriate age string
      String ageString;
      if (years > 0) {
        ageString = '$years ${years == 1 ? 'year' : 'years'}';
      } else if (months > 0) {
        ageString = '$months ${months == 1 ? 'month' : 'months'}';
      } else if (days >= 0) {
        ageString = '$days ${days == 1 ? 'day' : 'days'}';
      } else {
        ageString = 'Unknown age';
      }

      debugPrint('✅ Calculated age: $ageString');
      debugPrint('🔍 ========== AGE CALCULATION END ==========\n');

      return ageString;
    } catch (e, stackTrace) {
      debugPrint('❌ Error calculating age: $e');
      debugPrint('Stack trace: $stackTrace');
      debugPrint('🔍 ========== AGE CALCULATION END ==========\n');
      return 'Unknown age';
    }
  }

  void _logout(BuildContext context) async {
    final authState = Provider.of<AuthState>(context, listen: false);
    await authState.signOut();
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

class ImmunizationTrackingScreen extends StatefulWidget {
  final Map<String, dynamic> childData;

  const ImmunizationTrackingScreen({super.key, required this.childData});

  @override
  State<ImmunizationTrackingScreen> createState() =>
      _ImmunizationTrackingScreenState();
}

class _ImmunizationTrackingScreenState extends State<ImmunizationTrackingScreen>
    with SingleTickerProviderStateMixin {
  final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
      FlutterLocalNotificationsPlugin();

  List<VaccineSchedule> vaccineSchedule = [];
  Map<String, bool> completedVaccines = {};
  Map<String, DateTime?> vaccineDates = {};
  Map<String, bool> reminderEnabled = {};
  late TabController _tabController;
  bool _isInitialized = false;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    _initializeNotifications();
    _initializeVaccineSchedule();
    _loadVaccineData();
    // Mark as initialized after setup
    setState(() {
      _isInitialized = true;
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  void _initializeNotifications() async {
    const AndroidInitializationSettings initializationSettingsAndroid =
        AndroidInitializationSettings('@mipmap/ic_launcher');

    const InitializationSettings initializationSettings =
        InitializationSettings(android: initializationSettingsAndroid);

    await flutterLocalNotificationsPlugin.initialize(initializationSettings);
  }

  void _initializeVaccineSchedule() {
    final childDOB = _parseDateOfBirth(widget.childData['dateOfBirth']);
    if (childDOB == null) {
      debugPrint('❌ Could not parse child date of birth');
      return;
    }

    debugPrint('✅ Child DOB parsed successfully: $childDOB');

    vaccineSchedule = [
      // Birth vaccines
      VaccineSchedule(
        id: 'bcg',
        name: 'BCG',
        recommendedAge: 'Birth',
        dueDate: childDOB,
        route: 'Intradermal Right arm',
      ),
      VaccineSchedule(
        id: 'opv0',
        name: 'OPV0',
        recommendedAge: 'Birth',
        dueDate: childDOB,
        route: 'Oral',
      ),
      VaccineSchedule(
        id: 'opv1',
        name: 'OPV1',
        recommendedAge: 'Birth',
        dueDate: childDOB,
        route: 'Oral',
      ),
      // 6 weeks vaccines
      VaccineSchedule(
        id: 'rotavirus1',
        name: 'Rotavirus 1',
        recommendedAge: '6 weeks',
        dueDate: childDOB.add(const Duration(days: 42)),
        route: 'Oral',
      ),
      VaccineSchedule(
        id: 'pcv1',
        name: 'PCV1',
        recommendedAge: '6 weeks',
        dueDate: childDOB.add(const Duration(days: 42)),
        route: 'IM Right thigh',
      ),
      VaccineSchedule(
        id: 'hexavalent1',
        name: 'Hexavalent (DTaP-IPV-Hib-HBV)1',
        recommendedAge: '6 weeks',
        dueDate: childDOB.add(const Duration(days: 42)),
        route: 'IM Left thigh',
      ),
      // 10 weeks vaccine
      VaccineSchedule(
        id: 'hexavalent2',
        name: 'Hexavalent (DTaP-IPV-Hib-HBV)2',
        recommendedAge: '10 weeks',
        dueDate: childDOB.add(const Duration(days: 70)),
        route: 'IM Left thigh',
      ),
      // 14 weeks vaccines
      VaccineSchedule(
        id: 'rotavirus2',
        name: 'Rotavirus 2',
        recommendedAge: '14 weeks',
        dueDate: childDOB.add(const Duration(days: 98)),
        route: 'Oral',
      ),
      VaccineSchedule(
        id: 'pcv2',
        name: 'PCV2',
        recommendedAge: '14 weeks',
        dueDate: childDOB.add(const Duration(days: 98)),
        route: 'IM Right thigh',
      ),
      VaccineSchedule(
        id: 'hexavalent3',
        name: 'Hexavalent (DTaP-IPV-Hib-HBV)3',
        recommendedAge: '14 weeks',
        dueDate: childDOB.add(const Duration(days: 98)),
        route: 'IM Left thigh',
      ),
      // 6 months vaccine
      VaccineSchedule(
        id: 'measles1',
        name: 'Measles 1',
        recommendedAge: '6 months',
        dueDate: childDOB.add(const Duration(days: 180)),
        route: 'S/C Left thigh',
      ),
      // 9 months vaccine
      VaccineSchedule(
        id: 'pcv3',
        name: 'PCV 3',
        recommendedAge: '9 months',
        dueDate: childDOB.add(const Duration(days: 270)),
        route: 'IM Right Thigh',
      ),
      // 12 months vaccine
      VaccineSchedule(
        id: 'measles2',
        name: 'Measles 2',
        recommendedAge: '12 months',
        dueDate: childDOB.add(const Duration(days: 365)),
        route: 'S/C Right arm',
      ),
      // 18 months vaccine
      VaccineSchedule(
        id: 'hexavalent4',
        name: 'Hexavalent (DTaP-IPV-Hib-HBV)4',
        recommendedAge: '18 months',
        dueDate: childDOB.add(const Duration(days: 548)),
        route: 'IM Left arm',
      ),
      // 6 years vaccine
      VaccineSchedule(
        id: 'td1',
        name: 'Td',
        recommendedAge: '6 years',
        dueDate: childDOB.add(const Duration(days: 2190)),
        route: 'IM Left arm',
      ),
      // 12 years vaccine
      VaccineSchedule(
        id: 'td2',
        name: 'Td',
        recommendedAge: '12 years',
        dueDate: childDOB.add(const Duration(days: 4380)),
        route: 'IM Left arm',
      ),
    ];

    debugPrint(
      '✅ Vaccine schedule initialized with ${vaccineSchedule.length} vaccines',
    );
  }

  void _loadVaccineData() {
    // Load from shared preferences or database
    // For now, we'll initialize all as not completed
    for (var vaccine in vaccineSchedule) {
      completedVaccines[vaccine.id] = false;
      vaccineDates[vaccine.id] = null;
      reminderEnabled[vaccine.id] = false;
    }
  }

  @override
  Widget build(BuildContext context) {
    final childName = widget.childData['name'] ?? 'Child';

    // Show loading state while initializing
    if (!_isInitialized) {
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
            "$childName - Immunization",
            style: const TextStyle(
              color: Colors.black,
              fontWeight: FontWeight.bold,
            ),
          ),
          centerTitle: true,
        ),
        body: const Center(child: CircularProgressIndicator()),
      );
    }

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
          "$childName - Immunization",
          style: const TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        bottom: TabBar(
          controller: _tabController,
          labelColor: Colors.blue,
          unselectedLabelColor: Colors.grey,
          indicatorColor: Colors.blue,
          tabs: const [
            Tab(text: 'Schedule'),
            Tab(text: 'History'),
            Tab(text: 'Guide'),
          ],
        ),
      ),
      body: vaccineSchedule.isEmpty
          ? const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.error_outline, size: 64, color: Colors.grey),
                  SizedBox(height: 16),
                  Text(
                    'Unable to load immunization schedule',
                    style: TextStyle(fontSize: 16, color: Colors.grey),
                  ),
                  Text(
                    'Please check child\'s date of birth',
                    style: TextStyle(fontSize: 14, color: Colors.grey),
                  ),
                ],
              ),
            )
          : TabBarView(
              controller: _tabController,
              children: [
                _buildScheduleTab(),
                _buildHistoryTab(),
                _buildGuideTab(),
              ],
            ),
    );
  }

  Widget _buildScheduleTab() {
    final now = DateTime.now();
    final upcomingVaccines = vaccineSchedule
        .where(
          (v) => !(completedVaccines[v.id] ?? false) && v.dueDate.isAfter(now),
        )
        .toList();

    final overdueVaccines = vaccineSchedule
        .where(
          (v) => !(completedVaccines[v.id] ?? false) && v.dueDate.isBefore(now),
        )
        .toList();

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Overdue Section
          if (overdueVaccines.isNotEmpty) ...[
            _buildSectionHeader('Overdue Vaccinations', Colors.red),
            ...overdueVaccines.map((vaccine) => _buildVaccineCard(vaccine)),
            const SizedBox(height: 16),
          ],

          // Upcoming Section
          if (upcomingVaccines.isNotEmpty) ...[
            _buildSectionHeader('Upcoming Vaccinations', Colors.orange),
            ...upcomingVaccines.map((vaccine) => _buildVaccineCard(vaccine)),
            const SizedBox(height: 16),
          ],

          // If no vaccines are upcoming or overdue, show all vaccines
          if (upcomingVaccines.isEmpty && overdueVaccines.isEmpty) ...[
            _buildSectionHeader('All Vaccinations', Colors.blue),
            ...vaccineSchedule.map((vaccine) => _buildVaccineCard(vaccine)),
            const SizedBox(height: 16),
          ],

          // Completed Count
          _buildCompletionStats(),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _buildVaccineCard(VaccineSchedule vaccine) {
    final isCompleted = completedVaccines[vaccine.id] ?? false;
    final isReminderEnabled = reminderEnabled[vaccine.id] ?? false;

    return Card(
      elevation: 2,
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        vaccine.name,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Age: ${vaccine.recommendedAge}',
                        style: const TextStyle(
                          fontSize: 14,
                          color: Colors.grey,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
                if (isCompleted)
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.green,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.check_circle, color: Colors.white, size: 16),
                        SizedBox(width: 4),
                        Text(
                          'Completed',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                const Icon(
                  Icons.medical_services,
                  size: 16,
                  color: Colors.grey,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'Route: ${vaccine.route}',
                    style: const TextStyle(fontSize: 14),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                const Icon(Icons.calendar_today, size: 16, color: Colors.grey),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    isCompleted && vaccineDates[vaccine.id] != null
                        ? 'Completed: ${_formatDateLong(vaccineDates[vaccine.id]!)}'
                        : 'Due: ${_formatDateLong(vaccine.dueDate)}',
                    style: const TextStyle(fontSize: 14),
                  ),
                ),
              ],
            ),
            if (!isCompleted) ...[
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: SizedBox(
                      height: 45,
                      child: ElevatedButton.icon(
                        onPressed: () => _markAsCompleted(vaccine),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.green,
                          foregroundColor: Colors.white,
                        ),
                        icon: const Icon(Icons.check, size: 20),
                        label: const Text('Mark Completed'),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  const Icon(
                    Icons.notifications_outlined,
                    size: 20,
                    color: Colors.blue,
                  ),
                  const SizedBox(width: 8),
                  const Text(
                    'Reminder',
                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
                  ),
                  const Spacer(),
                  Switch(
                    value: isReminderEnabled,
                    onChanged: (value) => _toggleReminder(vaccine, value),
                    activeColor: Colors.blue,
                  ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildHistoryTab() {
    final completedVaccinesList = vaccineSchedule
        .where((v) => completedVaccines[v.id] == true)
        .toList();

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildSectionHeader('Completed Vaccinations', Colors.green),
          if (completedVaccinesList.isEmpty)
            const Padding(
              padding: EdgeInsets.all(16),
              child: Text(
                'No vaccinations completed yet',
                style: TextStyle(color: Colors.grey),
              ),
            )
          else
            ...completedVaccinesList.map(
              (vaccine) => Card(
                elevation: 2,
                margin: const EdgeInsets.only(bottom: 12),
                child: ListTile(
                  leading: const Icon(Icons.check_circle, color: Colors.green),
                  title: Text(vaccine.name),
                  subtitle: Text(
                    'Completed on ${_formatDateLong(vaccineDates[vaccine.id]!)}',
                  ),
                  trailing: IconButton(
                    icon: const Icon(Icons.edit),
                    onPressed: () => _editVaccineDate(vaccine),
                  ),
                ),
              ),
            ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _buildGuideTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildSectionHeader('Vaccination Guide', Colors.blue),
          const SizedBox(height: 16),
          _buildInfoCard(
            'Why Vaccinate?',
            'Vaccines protect children from serious diseases and help build their immune system.',
            Icons.medical_services,
          ),
          const SizedBox(height: 12),
          _buildInfoCard(
            'Schedule Importance',
            'Following the recommended schedule ensures optimal protection at the right time.',
            Icons.calendar_today,
          ),
          const SizedBox(height: 12),
          _buildInfoCard(
            'Side Effects',
            'Mild fever or soreness is normal. Contact your doctor if concerned.',
            Icons.info,
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title, Color color) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Text(
        title,
        style: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
          color: color,
        ),
      ),
    );
  }

  Widget _buildCompletionStats() {
    final total = vaccineSchedule.length;
    final completed = completedVaccines.values.where((v) => v).length;
    final percentage = total > 0 ? (completed / total * 100).round() : 0;

    return Card(
      elevation: 3,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Text(
              'Immunization Progress',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.blue.shade800,
              ),
            ),
            const SizedBox(height: 12),
            LinearProgressIndicator(
              value: total > 0 ? completed / total : 0,
              backgroundColor: Colors.grey.shade300,
              valueColor: AlwaysStoppedAnimation<Color>(
                percentage >= 80
                    ? Colors.green
                    : percentage >= 50
                    ? Colors.orange
                    : Colors.red,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              '$completed/$total vaccines completed ($percentage%)',
              style: const TextStyle(fontSize: 14),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoCard(String title, String content, IconData icon) {
    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Icon(icon, size: 40, color: Colors.blue),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    content,
                    style: const TextStyle(fontSize: 14, color: Colors.grey),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _markAsCompleted(VaccineSchedule vaccine) {
    setState(() {
      completedVaccines[vaccine.id] = true;
      vaccineDates[vaccine.id] = DateTime.now();
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${vaccine.name} marked as completed'),
        backgroundColor: Colors.green,
      ),
    );
  }

  void _editVaccineDate(VaccineSchedule vaccine) async {
    final selectedDate = await showDatePicker(
      context: context,
      initialDate: vaccineDates[vaccine.id] ?? DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime.now(),
    );

    if (selectedDate != null) {
      setState(() {
        vaccineDates[vaccine.id] = selectedDate;
      });
    }
  }

  void _toggleReminder(VaccineSchedule vaccine, bool value) async {
    setState(() {
      reminderEnabled[vaccine.id] = value;
    });

    if (value) {
      // Enable reminder
      const AndroidNotificationDetails androidPlatformChannelSpecifics =
          AndroidNotificationDetails(
            'vaccine_reminders',
            'Vaccine Reminders',
            channelDescription: 'Reminders for upcoming vaccinations',
            importance: Importance.high,
            priority: Priority.high,
          );

      const NotificationDetails platformChannelSpecifics = NotificationDetails(
        android: androidPlatformChannelSpecifics,
      );

      await flutterLocalNotificationsPlugin.show(
        vaccine.id.hashCode,
        'Vaccination Reminder Enabled',
        'You will be reminded about ${vaccine.name} due on ${_formatDateLong(vaccine.dueDate)}',
        platformChannelSpecifics,
      );

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Reminder enabled for ${vaccine.name}'),
          backgroundColor: Colors.blue,
        ),
      );
    } else {
      // Disable reminder
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Reminder disabled for ${vaccine.name}'),
          backgroundColor: Colors.grey,
        ),
      );
    }
  }

  void _setReminder(VaccineSchedule vaccine) async {
    const AndroidNotificationDetails androidPlatformChannelSpecifics =
        AndroidNotificationDetails(
          'vaccine_reminders',
          'Vaccine Reminders',
          channelDescription: 'Reminders for upcoming vaccinations',
          importance: Importance.high,
          priority: Priority.high,
        );

    const NotificationDetails platformChannelSpecifics = NotificationDetails(
      android: androidPlatformChannelSpecifics,
    );

    await flutterLocalNotificationsPlugin.show(
      0,
      'Vaccination Reminder',
      '${vaccine.name} is due on ${_formatDate(vaccine.dueDate)}',
      platformChannelSpecifics,
    );

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Reminder set for this vaccination'),
        backgroundColor: Colors.blue,
      ),
    );
  }

  int? _calculateDaysUntilDue(DateTime dueDate) {
    try {
      final now = DateTime.now();
      final difference = dueDate.difference(now);
      return difference.inDays;
    } catch (e) {
      debugPrint('Error calculating days until due: $e');
      return null;
    }
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }

  String _formatDateLong(DateTime date) {
    const months = [
      'January',
      'February',
      'March',
      'April',
      'May',
      'June',
      'July',
      'August',
      'September',
      'October',
      'November',
      'December',
    ];
    return '${date.day} ${months[date.month - 1]} ${date.year}';
  }

  DateTime? _parseDateOfBirth(dynamic dateData) {
    if (dateData == null) {
      debugPrint('⚠️ Date of birth is null');
      return null;
    }

    debugPrint(
      '📅 Parsing date data: $dateData (Type: ${dateData.runtimeType})',
    );

    // Handle DateTime objects directly
    if (dateData is DateTime) {
      debugPrint('✅ Date is already DateTime: $dateData');
      return dateData;
    }

    // Handle String formats
    if (dateData is String) {
      final trimmedDate = dateData.trim();
      debugPrint('🔍 Processing string date: "$trimmedDate"');

      // Handle "DD/MM/YYYY" format (e.g., "23/10/2024")
      if (trimmedDate.contains('/')) {
        final parts = trimmedDate.split('/');
        if (parts.length == 3) {
          final day = int.tryParse(parts[0].trim());
          final month = int.tryParse(parts[1].trim());
          final year = int.tryParse(parts[2].trim());

          debugPrint('📊 Parsed parts - Day: $day, Month: $month, Year: $year');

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
      // Handle ISO format "2025-09-09 00:00:00.000"
      else if (trimmedDate.contains('-')) {
        try {
          // Extract just the date part before the space
          final datePart = trimmedDate.split(' ')[0];
          final parsedDate = DateTime.parse(datePart);
          debugPrint('✅ Successfully parsed ISO date: $parsedDate');
          return parsedDate;
        } catch (e) {
          debugPrint('❌ Failed to parse ISO date: $e');
          // Try parsing the full string
          try {
            final parsedDate = DateTime.parse(trimmedDate);
            debugPrint('✅ Successfully parsed full ISO date: $parsedDate');
            return parsedDate;
          } catch (e2) {
            debugPrint('❌ Failed to parse full ISO date: $e2');
          }
        }
      }
    }

    debugPrint('❌ Failed to parse date, returning null');
    return null;
  }
}

class VaccineSchedule {
  final String id;
  final String name;
  final String recommendedAge;
  final DateTime dueDate;
  final String route;

  VaccineSchedule({
    required this.id,
    required this.name,
    required this.recommendedAge,
    required this.dueDate,
    required this.route,
  });
}

import 'package:flutter/material.dart';

class ImmunizationScreen extends StatefulWidget {
  final Map<String, dynamic> childData;

  const ImmunizationScreen({super.key, required this.childData});

  @override
  State<ImmunizationScreen> createState() => _ImmunizationScreenState();
}

class _ImmunizationScreenState extends State<ImmunizationScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final List<VaccineRecord> _vaccinationHistory = [];
  final List<VaccineSchedule> _vaccineSchedule = [];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(
      length: 3,
      vsync: this,
      initialIndex: 2,
    ); // Start with Guide tab (index 2)
    _loadSampleData();
    _generateVaccineSchedule();
  }

  void _loadSampleData() {
    _vaccinationHistory.addAll([
      VaccineRecord(
        vaccineName: 'BCG',
        dateAdministered: DateTime(2024, 1, 15),
        status: VaccineStatus.completed,
        healthcareProvider: 'City Health Clinic',
        batchNumber: 'BCG-2024-001',
        nextDoseDate: null,
        doseNumber: 1,
        totalDoses: 1,
      ),
      VaccineRecord(
        vaccineName: 'Hepatitis B - 1st Dose',
        dateAdministered: DateTime(2024, 1, 15),
        status: VaccineStatus.completed,
        healthcareProvider: 'City Health Clinic',
        batchNumber: 'HEPB-2024-001',
        nextDoseDate: DateTime(2024, 2, 15),
        doseNumber: 1,
        totalDoses: 3,
      ),
    ]);
  }

  void _generateVaccineSchedule() {
    final childBirthDate = _getChildBirthDate();
    final now = DateTime.now();

    _vaccineSchedule.clear();

    // Birth vaccines
    _addVaccineToSchedule('BCG', 'At Birth', 0, 1, 1, childBirthDate);
    _addVaccineToSchedule('OPV 0', 'At Birth', 0, 1, 1, childBirthDate);
    _addVaccineToSchedule('Hepatitis B 1', 'At Birth', 0, 1, 3, childBirthDate);

    // 6 Weeks vaccines
    _addVaccineToSchedule('DTwP 1', '6 Weeks', 1.5, 1, 5, childBirthDate);
    _addVaccineToSchedule('Hib 1', '6 Weeks', 1.5, 1, 4, childBirthDate);
    _addVaccineToSchedule('IPV 1', '6 Weeks', 1.5, 1, 4, childBirthDate);
    _addVaccineToSchedule(
      'Hepatitis B 2',
      '6 Weeks',
      1.5,
      2,
      3,
      childBirthDate,
    );
    _addVaccineToSchedule('Rotavirus 1', '6 Weeks', 1.5, 1, 3, childBirthDate);
    _addVaccineToSchedule('PCV 1', '6 Weeks', 1.5, 1, 4, childBirthDate);

    // 10 Weeks vaccines
    _addVaccineToSchedule('DTwP 2', '10 Weeks', 2.5, 2, 5, childBirthDate);
    _addVaccineToSchedule('Hib 2', '10 Weeks', 2.5, 2, 4, childBirthDate);
    _addVaccineToSchedule('IPV 2', '10 Weeks', 2.5, 2, 4, childBirthDate);
    _addVaccineToSchedule('Rotavirus 2', '10 Weeks', 2.5, 2, 3, childBirthDate);
    _addVaccineToSchedule('PCV 2', '10 Weeks', 2.5, 2, 4, childBirthDate);

    // 14 Weeks vaccines
    _addVaccineToSchedule('DTwP 3', '14 Weeks', 3.5, 3, 5, childBirthDate);
    _addVaccineToSchedule('Hib 3', '14 Weeks', 3.5, 3, 4, childBirthDate);
    _addVaccineToSchedule('IPV 3', '14 Weeks', 3.5, 3, 4, childBirthDate);
    _addVaccineToSchedule('Rotavirus 3', '14 Weeks', 3.5, 3, 3, childBirthDate);
    _addVaccineToSchedule('PCV 3', '14 Weeks', 3.5, 3, 4, childBirthDate);

    // 6-9 Months vaccines
    _addVaccineToSchedule('Influenza', '6-9 Months', 6, 1, 1, childBirthDate);
    _addVaccineToSchedule(
      'Typhoid Conjugate',
      '6-9 Months',
      6,
      1,
      1,
      childBirthDate,
    );

    // 9-12 Months vaccines
    _addVaccineToSchedule('MMR 1', '9-12 Months', 9, 1, 2, childBirthDate);
    _addVaccineToSchedule(
      'Hepatitis A 1',
      '9-12 Months',
      9,
      1,
      2,
      childBirthDate,
    );

    // 12-15 Months vaccines
    _addVaccineToSchedule(
      'PCV Booster',
      '12-15 Months',
      13,
      1,
      1,
      childBirthDate,
    );
    _addVaccineToSchedule(
      'Hib Booster',
      '12-15 Months',
      13,
      1,
      1,
      childBirthDate,
    );

    // 15-18 Months vaccines
    _addVaccineToSchedule(
      'DTwP Booster 1',
      '15-18 Months',
      16,
      1,
      1,
      childBirthDate,
    );
    _addVaccineToSchedule(
      'IPV Booster 1',
      '15-18 Months',
      16,
      1,
      1,
      childBirthDate,
    );
    _addVaccineToSchedule('MMR 2', '15-18 Months', 16, 2, 2, childBirthDate);

    _updateVaccineStatus(childBirthDate, now);
  }

  void _addVaccineToSchedule(
    String name,
    String age,
    double dueMonths,
    int doseNumber,
    int totalDoses,
    DateTime childBirthDate,
  ) {
    final dueDate = DateTime(
      childBirthDate.year,
      childBirthDate.month + dueMonths.round(),
      childBirthDate.day,
    );

    _vaccineSchedule.add(
      VaccineSchedule(
        vaccineName: name,
        recommendedAge: age,
        dueDate: dueDate,
        status: VaccineStatus.upcoming,
        doseNumber: doseNumber,
        totalDoses: totalDoses,
      ),
    );
  }

  void _updateVaccineStatus(DateTime childBirthDate, DateTime now) {
    for (var schedule in _vaccineSchedule) {
      final completedVaccine = _vaccinationHistory.firstWhere(
        (record) =>
            record.vaccineName == schedule.vaccineName &&
            record.doseNumber == schedule.doseNumber,
        orElse: () => VaccineRecord(
          vaccineName: '',
          dateAdministered: DateTime.now(),
          status: VaccineStatus.upcoming,
          healthcareProvider: '',
          batchNumber: '',
          doseNumber: 0,
          totalDoses: 0,
        ),
      );

      if (completedVaccine.vaccineName.isNotEmpty) {
        schedule.status = VaccineStatus.completed;
      } else {
        if (schedule.dueDate.isBefore(now)) {
          schedule.status = VaccineStatus.overdue;
        } else if (schedule.dueDate.isAfter(now)) {
          schedule.status = VaccineStatus.upcoming;
        } else {
          schedule.status = VaccineStatus.upcoming;
        }
      }
    }

    _vaccineSchedule.sort((a, b) {
      if (a.status == VaccineStatus.completed &&
          b.status != VaccineStatus.completed)
        return -1;
      if (a.status != VaccineStatus.completed &&
          b.status == VaccineStatus.completed)
        return 1;
      if (a.status == VaccineStatus.overdue &&
          b.status == VaccineStatus.upcoming)
        return -1;
      if (a.status == VaccineStatus.upcoming &&
          b.status == VaccineStatus.overdue)
        return 1;
      return a.dueDate.compareTo(b.dueDate);
    });
  }

  void _markAsCompleted(VaccineSchedule vaccine) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Mark as Completed'),
        content: Text('Mark "${vaccine.vaccineName}" as completed?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              _addVaccinationRecord(vaccine);
              Navigator.pop(context);
            },
            child: const Text('Mark Completed'),
          ),
        ],
      ),
    );
  }

  void _addVaccinationRecord(VaccineSchedule vaccine) {
    final record = VaccineRecord(
      vaccineName: vaccine.vaccineName,
      dateAdministered: DateTime.now(),
      status: VaccineStatus.completed,
      healthcareProvider: 'Marked by Parent',
      batchNumber: 'PARENT-${DateTime.now().millisecondsSinceEpoch}',
      nextDoseDate: vaccine.doseNumber < vaccine.totalDoses
          ? DateTime.now().add(const Duration(days: 60))
          : null,
      doseNumber: vaccine.doseNumber,
      totalDoses: vaccine.totalDoses,
    );

    setState(() {
      _vaccinationHistory.add(record);
      _generateVaccineSchedule();
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${vaccine.vaccineName} marked as completed!'),
        backgroundColor: Colors.green,
        duration: const Duration(seconds: 2),
      ),
    );
  }

  void _setReminder(VaccineSchedule vaccine) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Set Reminder'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Set reminder for "${vaccine.vaccineName}"'),
            const SizedBox(height: 16),
            const Text(
              'Reminder will be set for:',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text('• 1 day before due date'),
            Text('• On the due date'),
            Text('• 3 days after if overdue'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              _scheduleReminder(vaccine);
              Navigator.pop(context);
            },
            child: const Text('Set Reminder'),
          ),
        ],
      ),
    );
  }

  void _scheduleReminder(VaccineSchedule vaccine) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Reminder set for ${vaccine.vaccineName}'),
        backgroundColor: Colors.blue,
        duration: const Duration(seconds: 3),
      ),
    );
  }

  double _calculateChildAgeInMonths(DateTime birthDate) {
    final now = DateTime.now();
    final months =
        (now.year - birthDate.year) * 12 + (now.month - birthDate.month);
    final days = now.day - birthDate.day;
    return months + (days / 30);
  }

  DateTime _getChildBirthDate() {
    final dateOfBirth = widget.childData['dateOfBirth'];
    if (dateOfBirth is DateTime) return dateOfBirth;
    if (dateOfBirth is String) {
      try {
        if (dateOfBirth.contains('/')) {
          final parts = dateOfBirth.split('/');
          if (parts.length == 3) {
            final day = int.parse(parts[0]);
            final month = int.parse(parts[1]);
            final year = int.parse(parts[2]);
            return DateTime(year, month, day);
          }
        }
        return DateTime.parse(dateOfBirth);
      } catch (e) {
        print('Error parsing birth date: $e');
      }
    }
    return DateTime.now();
  }

  String _formatDate(DateTime date) {
    const months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];
    return '${months[date.month - 1]} ${date.day}, ${date.year}';
  }

  @override
  Widget build(BuildContext context) {
    final childBirthDate = _getChildBirthDate();
    final childAge = _calculateChildAgeInMonths(childBirthDate);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.blue, size: 28),
          onPressed: () => Navigator.pop(context),
        ),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "${widget.childData['name'] ?? 'Child'} - Immunization",
              style: const TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
            ),
            Text(
              'Age: ${childAge.toStringAsFixed(1)} months',
              style: const TextStyle(color: Colors.grey, fontSize: 12),
            ),
          ],
        ),
        centerTitle: false,
        bottom: TabBar(
          controller: _tabController,
          labelColor: Colors.blue,
          unselectedLabelColor: Colors.grey,
          indicatorColor: Colors.blue,
          tabs: const [
            Tab(text: 'Schedule'),
            Tab(text: 'History'),
            Tab(text: 'Guide'), // Guide is now the third tab (index 2)
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildScheduleTab(),
          _buildHistoryTab(),
          _buildGuideTab(), // Guide content
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _addNewVaccinationRecord,
        backgroundColor: Colors.blue,
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }

  Widget _buildScheduleTab() {
    final completedCount = _vaccineSchedule
        .where((v) => v.status == VaccineStatus.completed)
        .length;
    final overdueCount = _vaccineSchedule
        .where((v) => v.status == VaccineStatus.overdue)
        .length;
    final upcomingCount = _vaccineSchedule
        .where((v) => v.status == VaccineStatus.upcoming)
        .length;
    final total = _vaccineSchedule.length;
    final percentage = total > 0 ? (completedCount / total) * 100 : 0;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [Colors.blue.shade50, Colors.green.shade50],
              ),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                Stack(
                  alignment: Alignment.center,
                  children: [
                    SizedBox(
                      width: 80,
                      height: 80,
                      child: CircularProgressIndicator(
                        value: percentage / 100,
                        strokeWidth: 8,
                        backgroundColor: Colors.grey.shade300,
                        valueColor: AlwaysStoppedAnimation<Color>(
                          percentage >= 80
                              ? Colors.green
                              : percentage >= 50
                              ? Colors.orange
                              : Colors.blue,
                        ),
                      ),
                    ),
                    Text(
                      '${percentage.round()}%',
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Vaccination Progress',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text('$completedCount of $total vaccines completed'),
                      const SizedBox(height: 4),
                      LinearProgressIndicator(
                        value: percentage / 100,
                        backgroundColor: Colors.grey.shade300,
                        valueColor: AlwaysStoppedAnimation<Color>(
                          percentage >= 80
                              ? Colors.green
                              : percentage >= 50
                              ? Colors.orange
                              : Colors.blue,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          _buildStatItem(
                            completedCount,
                            'Completed',
                            Colors.green,
                          ),
                          _buildStatItem(overdueCount, 'Overdue', Colors.red),
                          _buildStatItem(
                            upcomingCount,
                            'Upcoming',
                            Colors.orange,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),

          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: _setAllReminders,
                  icon: const Icon(Icons.notifications_active),
                  label: const Text('Set All Reminders'),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: _viewVaccinationCard,
                  icon: const Icon(Icons.credit_card),
                  label: const Text('Vaccination Card'),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),

          const Text(
            'Vaccination Schedule',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),

          if (_vaccineSchedule.isEmpty)
            const Center(
              child: Column(
                children: [
                  Icon(Icons.schedule, size: 64, color: Colors.grey),
                  SizedBox(height: 16),
                  Text(
                    'No vaccines scheduled yet',
                    style: TextStyle(fontSize: 16, color: Colors.grey),
                  ),
                ],
              ),
            )
          else
            ..._vaccineSchedule.map(
              (vaccine) => _buildVaccineScheduleItem(vaccine),
            ),
        ],
      ),
    );
  }

  Widget _buildVaccineScheduleItem(VaccineSchedule vaccine) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        contentPadding: const EdgeInsets.all(16),
        leading: Container(
          width: 50,
          height: 50,
          decoration: BoxDecoration(
            color: _getStatusColor(vaccine.status).withOpacity(0.1),
            shape: BoxShape.circle,
          ),
          child: Icon(
            _getStatusIcon(vaccine.status),
            color: _getStatusColor(vaccine.status),
          ),
        ),
        title: Text(
          vaccine.vaccineName,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 4),
            Text('Recommended: ${vaccine.recommendedAge}'),
            Text('Due: ${_formatDate(vaccine.dueDate)}'),
            if (vaccine.totalDoses > 1)
              Text('Dose ${vaccine.doseNumber} of ${vaccine.totalDoses}'),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              decoration: BoxDecoration(
                color: _getStatusColor(vaccine.status).withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                _getStatusText(vaccine.status),
                style: TextStyle(
                  color: _getStatusColor(vaccine.status),
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        ),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (vaccine.status != VaccineStatus.completed) ...[
              IconButton(
                icon: const Icon(Icons.check_circle_outline),
                onPressed: () => _markAsCompleted(vaccine),
                tooltip: 'Mark as Completed',
              ),
              IconButton(
                icon: const Icon(Icons.notifications_none),
                onPressed: () => _setReminder(vaccine),
                tooltip: 'Set Reminder',
              ),
            ] else
              const Icon(Icons.check_circle, color: Colors.green, size: 28),
          ],
        ),
      ),
    );
  }

  Widget _buildHistoryTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Vaccination History',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),

          if (_vaccinationHistory.isEmpty)
            const Center(
              child: Column(
                children: [
                  Icon(Icons.history, size: 64, color: Colors.grey),
                  SizedBox(height: 16),
                  Text(
                    'No vaccination records yet',
                    style: TextStyle(fontSize: 16, color: Colors.grey),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Tap the + button to add your first vaccination record',
                    style: TextStyle(fontSize: 14, color: Colors.grey),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            )
          else
            ..._vaccinationHistory.map(
              (record) => _buildVaccineHistoryItem(record),
            ),
        ],
      ),
    );
  }

  Widget _buildVaccineHistoryItem(VaccineRecord record) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        contentPadding: const EdgeInsets.all(16),
        leading: Container(
          width: 50,
          height: 50,
          decoration: BoxDecoration(
            color: Colors.green.withOpacity(0.1),
            shape: BoxShape.circle,
          ),
          child: const Icon(Icons.check_circle, color: Colors.green),
        ),
        title: Text(
          record.vaccineName,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 4),
            Text('Date: ${_formatDate(record.dateAdministered)}'),
            Text('Provider: ${record.healthcareProvider}'),
            if (record.batchNumber.isNotEmpty)
              Text('Batch: ${record.batchNumber}'),
            if (record.nextDoseDate != null)
              Text('Next dose: ${_formatDate(record.nextDoseDate!)}'),
            if (record.totalDoses > 1)
              Text('Dose ${record.doseNumber} of ${record.totalDoses}'),
          ],
        ),
        trailing: IconButton(
          icon: const Icon(Icons.photo_library),
          onPressed: () => _viewVaccineCertificate(record),
        ),
      ),
    );
  }

  Widget _buildGuideTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Child Immunization Guide',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          Text(
            'Essential vaccines to protect your children from preventable diseases',
            style: TextStyle(color: Colors.grey[600]),
          ),
          const SizedBox(height: 30),

          _buildVaccineCard('At Birth', [
            _buildVaccineItem(
              'BCG',
              'Intradermal - Right upper arm',
              'Protects against tuberculosis',
            ),
            _buildVaccineItem('OPV 0', 'Oral', 'First dose against polio'),
            _buildVaccineItem(
              'Hepatitis B 1',
              'Intramuscular - Thigh',
              'First dose against Hepatitis B',
            ),
          ]),

          _buildVaccineCard('6 Weeks', [
            _buildVaccineItem(
              'DTwP 1',
              'Intramuscular - Thigh',
              'Diphtheria, Tetanus, Pertussis',
            ),
            _buildVaccineItem(
              'Hib 1',
              'Intramuscular - Thigh',
              'Haemophilus influenzae type B',
            ),
            _buildVaccineItem(
              'IPV 1',
              'Intramuscular - Thigh',
              'Inactivated Polio Vaccine',
            ),
            _buildVaccineItem(
              'Hepatitis B 2',
              'Intramuscular - Thigh',
              'Second dose',
            ),
            _buildVaccineItem(
              'Rotavirus 1',
              'Oral',
              'Protects against rotavirus diarrhea',
            ),
            _buildVaccineItem(
              'PCV 1',
              'Intramuscular - Thigh',
              'Pneumococcal conjugate vaccine',
            ),
          ]),

          _buildVaccineCard('10 Weeks', [
            _buildVaccineItem('DTwP 2', 'Intramuscular - Thigh', 'Second dose'),
            _buildVaccineItem('Hib 2', 'Intramuscular - Thigh', 'Second dose'),
            _buildVaccineItem('IPV 2', 'Intramuscular - Thigh', 'Second dose'),
            _buildVaccineItem('Rotavirus 2', 'Oral', 'Second dose'),
            _buildVaccineItem('PCV 2', 'Intramuscular - Thigh', 'Second dose'),
          ]),

          _buildVaccineCard('14 Weeks', [
            _buildVaccineItem('DTwP 3', 'Intramuscular - Thigh', 'Third dose'),
            _buildVaccineItem('Hib 3', 'Intramuscular - Thigh', 'Third dose'),
            _buildVaccineItem('IPV 3', 'Intramuscular - Thigh', 'Third dose'),
            _buildVaccineItem('Rotavirus 3', 'Oral', 'Third dose'),
            _buildVaccineItem('PCV 3', 'Intramuscular - Thigh', 'Third dose'),
          ]),

          _buildVaccineCard('6-9 Months', [
            _buildVaccineItem(
              'Influenza',
              'Intramuscular - Thigh',
              'Annual flu vaccine',
            ),
            _buildVaccineItem(
              'Typhoid Conjugate',
              'Intramuscular - Thigh',
              'Protects against typhoid',
            ),
          ]),

          _buildVaccineCard('9-12 Months', [
            _buildVaccineItem(
              'MMR 1',
              'Subcutaneous - Thigh',
              'Measles, Mumps, Rubella',
            ),
            _buildVaccineItem(
              'Hepatitis A 1',
              'Intramuscular - Thigh',
              'First dose',
            ),
          ]),

          _buildVaccineCard('12-15 Months', [
            _buildVaccineItem(
              'PCV Booster',
              'Intramuscular - Thigh',
              'Booster dose',
            ),
            _buildVaccineItem(
              'Hib Booster',
              'Intramuscular - Thigh',
              'Booster dose',
            ),
          ]),

          _buildVaccineCard('15-18 Months', [
            _buildVaccineItem(
              'DTwP Booster 1',
              'Intramuscular - Thigh',
              'First booster',
            ),
            _buildVaccineItem(
              'IPV Booster 1',
              'Intramuscular - Thigh',
              'First booster',
            ),
            _buildVaccineItem('MMR 2', 'Subcutaneous - Thigh', 'Second dose'),
          ]),

          const SizedBox(height: 20),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.blue[50],
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Why Vaccinations Are Important:',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
                const SizedBox(height: 8),
                Text(
                  '• Protect against serious, preventable diseases\n'
                  '• Build immunity in early childhood\n'
                  '• Prevent outbreaks in communities\n'
                  '• Safe and scientifically proven\n'
                  '• Required for school admission in many areas',
                  style: TextStyle(color: Colors.grey[700]),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildVaccineCard(String age, List<Widget> vaccines) {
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
            age,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.blue,
            ),
          ),
          const SizedBox(height: 12),
          Column(children: vaccines),
        ],
      ),
    );
  }

  Widget _buildVaccineItem(String name, String route, String importance) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 8,
            height: 8,
            margin: const EdgeInsets.only(top: 6, right: 12),
            decoration: const BoxDecoration(
              color: Colors.green,
              shape: BoxShape.circle,
            ),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  route,
                  style: TextStyle(color: Colors.grey[600], fontSize: 14),
                ),
                const SizedBox(height: 4),
                Text(
                  importance,
                  style: TextStyle(color: Colors.grey[700], fontSize: 12),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatItem(int count, String label, Color color) {
    return Column(
      children: [
        Text(
          count.toString(),
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
        Text(label, style: const TextStyle(fontSize: 12, color: Colors.grey)),
      ],
    );
  }

  void _setAllReminders() {
    final upcomingVaccines = _vaccineSchedule
        .where((v) => v.status != VaccineStatus.completed)
        .toList();

    if (upcomingVaccines.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('No upcoming vaccines to set reminders for'),
        ),
      );
      return;
    }

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Set All Reminders'),
        content: Text(
          'Set reminders for all ${upcomingVaccines.length} upcoming vaccines?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              for (var vaccine in upcomingVaccines) {
                _scheduleReminder(vaccine);
              }
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    'Reminders set for ${upcomingVaccines.length} vaccines',
                  ),
                  backgroundColor: Colors.blue,
                  duration: const Duration(seconds: 3),
                ),
              );
            },
            child: const Text('Set All'),
          ),
        ],
      ),
    );
  }

  void _viewVaccinationCard() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Vaccination Card'),
        content: const Text(
          'This would show a digital vaccination card with QR code for sharing with schools and healthcare providers.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Vaccination card shared')),
              );
            },
            child: const Text('Share'),
          ),
        ],
      ),
    );
  }

  void _viewVaccineCertificate(VaccineRecord record) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Vaccine Certificate'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Vaccine: ${record.vaccineName}'),
            Text('Date: ${_formatDate(record.dateAdministered)}'),
            Text('Provider: ${record.healthcareProvider}'),
            if (record.batchNumber.isNotEmpty)
              Text('Batch: ${record.batchNumber}'),
          ],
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

  void _addNewVaccinationRecord() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) => AddVaccinationRecordSheet(
        onSave: (record) {
          setState(() {
            _vaccinationHistory.add(record);
            _generateVaccineSchedule();
          });
          Navigator.pop(context);
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Vaccination record added successfully'),
            ),
          );
        },
      ),
    );
  }

  Color _getStatusColor(VaccineStatus status) {
    switch (status) {
      case VaccineStatus.completed:
        return Colors.green;
      case VaccineStatus.upcoming:
        return Colors.orange;
      case VaccineStatus.overdue:
        return Colors.red;
    }
  }

  IconData _getStatusIcon(VaccineStatus status) {
    switch (status) {
      case VaccineStatus.completed:
        return Icons.check_circle;
      case VaccineStatus.upcoming:
        return Icons.schedule;
      case VaccineStatus.overdue:
        return Icons.warning;
    }
  }

  String _getStatusText(VaccineStatus status) {
    switch (status) {
      case VaccineStatus.completed:
        return 'Completed';
      case VaccineStatus.upcoming:
        return 'Upcoming';
      case VaccineStatus.overdue:
        return 'Overdue';
    }
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }
}

// DATA MODELS
enum VaccineStatus { completed, upcoming, overdue }

class VaccineRecord {
  final String vaccineName;
  final DateTime dateAdministered;
  final VaccineStatus status;
  final String healthcareProvider;
  final String batchNumber;
  final DateTime? nextDoseDate;
  final int doseNumber;
  final int totalDoses;

  VaccineRecord({
    required this.vaccineName,
    required this.dateAdministered,
    required this.status,
    required this.healthcareProvider,
    required this.batchNumber,
    this.nextDoseDate,
    required this.doseNumber,
    required this.totalDoses,
  });
}

class VaccineSchedule {
  String vaccineName;
  String recommendedAge;
  DateTime dueDate;
  VaccineStatus status;
  int doseNumber;
  int totalDoses;

  VaccineSchedule({
    required this.vaccineName,
    required this.recommendedAge,
    required this.dueDate,
    required this.status,
    required this.doseNumber,
    required this.totalDoses,
  });
}

// ADD VACCINATION RECORD SHEET
class AddVaccinationRecordSheet extends StatefulWidget {
  final Function(VaccineRecord) onSave;

  const AddVaccinationRecordSheet({super.key, required this.onSave});

  @override
  State<AddVaccinationRecordSheet> createState() =>
      _AddVaccinationRecordSheetState();
}

class _AddVaccinationRecordSheetState extends State<AddVaccinationRecordSheet> {
  final _formKey = GlobalKey<FormState>();
  final _vaccineNameController = TextEditingController();
  final _healthcareProviderController = TextEditingController();
  final _batchNumberController = TextEditingController();
  DateTime _selectedDate = DateTime.now();
  int _doseNumber = 1;
  int _totalDoses = 1;

  String _formatDate(DateTime date) {
    const months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];
    return '${months[date.month - 1]} ${date.day}, ${date.year}';
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Add Vaccination Record',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _vaccineNameController,
              decoration: const InputDecoration(
                labelText: 'Vaccine Name',
                border: OutlineInputBorder(),
              ),
              validator: (value) => value == null || value.isEmpty
                  ? 'Please enter vaccine name'
                  : null,
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _healthcareProviderController,
              decoration: const InputDecoration(
                labelText: 'Healthcare Provider',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _batchNumberController,
              decoration: const InputDecoration(
                labelText: 'Batch/Lot Number',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: ListTile(
                    title: const Text('Dose Number'),
                    subtitle: Text('$_doseNumber of $_totalDoses'),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.remove),
                  onPressed: _doseNumber > 1
                      ? () => setState(() => _doseNumber--)
                      : null,
                ),
                IconButton(
                  icon: const Icon(Icons.add),
                  onPressed: _doseNumber < _totalDoses
                      ? () => setState(() => _doseNumber++)
                      : null,
                ),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: ListTile(
                    title: const Text('Total Doses'),
                    subtitle: Text('$_totalDoses'),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.remove),
                  onPressed: _totalDoses > 1
                      ? () => setState(() => _totalDoses--)
                      : null,
                ),
                IconButton(
                  icon: const Icon(Icons.add),
                  onPressed: () => setState(() => _totalDoses++),
                ),
              ],
            ),
            const SizedBox(height: 16),
            ListTile(
              title: const Text('Date Administered'),
              subtitle: Text(_formatDate(_selectedDate)),
              trailing: IconButton(
                icon: const Icon(Icons.calendar_today),
                onPressed: _selectDate,
              ),
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _saveRecord,
                child: const Text('Save Record'),
              ),
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }

  Future<void> _selectDate() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
    );
    if (picked != null && picked != _selectedDate) {
      setState(() => _selectedDate = picked);
    }
  }

  void _saveRecord() {
    if (_formKey.currentState!.validate()) {
      final record = VaccineRecord(
        vaccineName: _vaccineNameController.text,
        dateAdministered: _selectedDate,
        status: VaccineStatus.completed,
        healthcareProvider: _healthcareProviderController.text,
        batchNumber: _batchNumberController.text,
        nextDoseDate: _doseNumber < _totalDoses
            ? DateTime(
                _selectedDate.year,
                _selectedDate.month + 2,
                _selectedDate.day,
              )
            : null,
        doseNumber: _doseNumber,
        totalDoses: _totalDoses,
      );
      widget.onSave(record);
    }
  }

  @override
  void dispose() {
    _vaccineNameController.dispose();
    _healthcareProviderController.dispose();
    _batchNumberController.dispose();
    super.dispose();
  }
}

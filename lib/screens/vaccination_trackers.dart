import 'package:flutter/material.dart';

class VaccinationTrackerPage extends StatelessWidget {
  final Map<String, dynamic>? child; // Make child optional

  const VaccinationTrackerPage({super.key, this.child});

  @override
  Widget build(BuildContext context) {
    // If child data is provided, show child-specific view
    if (child != null) {
      return _buildChildVaccinationSchedule(child!);
    }

    // Otherwise show default view
    return Scaffold(
      appBar: AppBar(
        title: const Text('Vaccination Tracker'),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.child_care, size: 64, color: Colors.grey),
            SizedBox(height: 16),
            Text(
              'Select a child to view vaccination schedule',
              style: TextStyle(fontSize: 16, color: Colors.grey),
            ),
            SizedBox(height: 8),
            Text(
              'Go to a child\'s detail page and click Immunization',
              style: TextStyle(fontSize: 12, color: Colors.grey),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildChildVaccinationSchedule(Map<String, dynamic> child) {
    final DateTime dob = child['dateOfBirth'];
    final int ageInDays = DateTime.now().difference(dob).inDays;
    final int ageInMonths = (ageInDays / 30.44).round();
    final List<VaccineSchedule> vaccineSchedule = _getVaccineSchedule(
      dob,
      ageInDays,
    );

    // Sort vaccines by due date
    vaccineSchedule.sort((a, b) => a.dueDate.compareTo(b.dueDate));

    // Filter vaccines by status
    final dueNowVaccines = vaccineSchedule
        .where((v) => v.status == VaccineStatus.dueNow)
        .toList();
    final upcomingVaccines = vaccineSchedule
        .where((v) => v.status == VaccineStatus.upcoming)
        .toList();
    final completedVaccines = vaccineSchedule
        .where((v) => v.status == VaccineStatus.completed)
        .toList();
    final futureVaccines = vaccineSchedule
        .where((v) => v.status == VaccineStatus.future)
        .toList();
    final hasCurrentVaccines =
        dueNowVaccines.isNotEmpty ||
        upcomingVaccines.isNotEmpty ||
        completedVaccines.isNotEmpty;

    return Scaffold(
      appBar: AppBar(
        title: Text('${child['name']} - Vaccination Schedule'),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Child Info Header
            _buildChildInfoHeader(child, ageInDays, ageInMonths),
            const SizedBox(height: 20),

            // Due Now Section
            if (dueNowVaccines.isNotEmpty)
              _buildVaccineSection('Due Now', dueNowVaccines, Colors.orange),

            // Upcoming Section
            if (upcomingVaccines.isNotEmpty)
              _buildVaccineSection(
                'Upcoming Vaccines',
                upcomingVaccines,
                Colors.blue,
              ),

            // Completed Section
            if (completedVaccines.isNotEmpty)
              _buildVaccineSection(
                'Completed Vaccines',
                completedVaccines,
                Colors.green,
              ),

            // Future Vaccines Section
            if (futureVaccines.isNotEmpty)
              _buildVaccineSection(
                'Future Vaccines',
                futureVaccines,
                Colors.grey,
              ),

            // Important Notes
            const SizedBox(height: 20),
            _buildImportantNotes(),

            // No vaccines message
            if (!hasCurrentVaccines) _buildNoVaccinesMessage(ageInDays),
          ],
        ),
      ),
    );
  }

  // ... rest of the methods remain exactly the same as the previous working version
  Widget _buildChildInfoHeader(
    Map<String, dynamic> child,
    int ageInDays,
    int ageInMonths,
  ) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.blue[50],
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.blue[100]!),
      ),
      child: Row(
        children: [
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              color: Colors.blue[100],
              borderRadius: BorderRadius.circular(25),
            ),
            child: Icon(Icons.child_care, color: Colors.blue[700], size: 30),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  child['name'],
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  '${child['age']} • $ageInDays days old ($ageInMonths months)',
                  style: TextStyle(color: Colors.grey[600]),
                ),
                const SizedBox(height: 4),
                Text(
                  'Born: ${_formatDate(child['dateOfBirth'])}',
                  style: TextStyle(color: Colors.grey[600], fontSize: 12),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildVaccineSection(
    String title,
    List<VaccineSchedule> vaccines,
    Color color,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 20),
        Text(
          title,
          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        Column(
          children: vaccines
              .map((vaccine) => _buildVaccineCard(vaccine, color))
              .toList(),
        ),
      ],
    );
  }

  Widget _buildVaccineCard(VaccineSchedule vaccine, Color color) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header Row with Vaccine Name and Status
          Row(
            children: [
              // Vaccine Icon
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: color.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Icon(
                  _getVaccineIcon(vaccine.status),
                  color: color,
                  size: 20,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  vaccine.name,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
              ),
              // Status Badge
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: color,
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  _getStatusText(vaccine.status),
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),

          // Vaccine Description
          Text(
            vaccine.description,
            style: TextStyle(color: Colors.grey[600], fontSize: 14),
          ),
          const SizedBox(height: 8),

          // Due Date and Age Information
          Wrap(
            spacing: 16,
            runSpacing: 8,
            children: [
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.calendar_today, size: 14, color: Colors.grey[600]),
                  const SizedBox(width: 4),
                  Text(
                    'Due: ${_formatDate(vaccine.dueDate)}',
                    style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                  ),
                ],
              ),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.access_time, size: 14, color: Colors.grey[600]),
                  const SizedBox(width: 4),
                  Text(
                    'Age: ${vaccine.recommendedAge}',
                    style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                  ),
                ],
              ),
            ],
          ),

          // Completed Date if applicable
          if (vaccine.status == VaccineStatus.completed) ...[
            const SizedBox(height: 8),
            Text(
              'Completed: ${_formatDate(vaccine.completedDate!)}',
              style: TextStyle(
                color: Colors.green[600],
                fontSize: 12,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildImportantNotes() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.orange[50],
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Important Notes:',
            style: TextStyle(fontWeight: FontWeight.bold, color: Colors.orange),
          ),
          const SizedBox(height: 8),
          Text(
            '• Always consult with your healthcare provider before vaccinations\n'
            '• Bring your child\'s vaccination record to every appointment\n'
            '• Some vaccines require multiple doses for full protection\n'
            '• Report any adverse reactions to your healthcare provider immediately',
            style: TextStyle(color: Colors.grey[700], fontSize: 12),
          ),
        ],
      ),
    );
  }

  Widget _buildNoVaccinesMessage(int ageInDays) {
    return Container(
      padding: const EdgeInsets.all(40),
      child: Column(
        children: [
          Icon(Icons.medical_services, size: 64, color: Colors.grey[400]),
          const SizedBox(height: 16),
          const Text(
            'No Vaccines Due Yet',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.grey,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Your child is $ageInDays days old. First vaccines typically start at 6 weeks.',
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.grey[600]),
          ),
        ],
      ),
    );
  }

  // Helper Methods
  IconData _getVaccineIcon(VaccineStatus status) {
    switch (status) {
      case VaccineStatus.dueNow:
        return Icons.warning;
      case VaccineStatus.upcoming:
        return Icons.schedule;
      case VaccineStatus.completed:
        return Icons.check_circle;
      case VaccineStatus.future:
        return Icons.calendar_today;
      case VaccineStatus.overdue:
        // TODO: Handle this case.
        throw UnimplementedError();
    }
  }

  String _getStatusText(VaccineStatus status) {
    switch (status) {
      case VaccineStatus.dueNow:
        return 'DUE NOW';
      case VaccineStatus.upcoming:
        return 'UPCOMING';
      case VaccineStatus.completed:
        return 'DONE';
      case VaccineStatus.future:
        return 'FUTURE';
      case VaccineStatus.overdue:
        // TODO: Handle this case.
        throw UnimplementedError();
    }
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }

  // Vaccine Schedule Logic (same as before)
  List<VaccineSchedule> _getVaccineSchedule(DateTime dob, int ageInDays) {
    final List<VaccineSchedule> schedule = [];

    // Helper function to calculate due date
    DateTime calculateDueDate(int daysFromBirth) =>
        dob.add(Duration(days: daysFromBirth));

    // Helper function to determine status
    VaccineStatus determineStatus(
      DateTime dueDate,
      int ageInDays,
      int requiredAgeDays,
    ) {
      if (ageInDays >= requiredAgeDays + 7) {
        // Consider completed if 7 days past due
        return VaccineStatus.completed;
      } else if (ageInDays >= requiredAgeDays) {
        return VaccineStatus.dueNow;
      } else if (requiredAgeDays - ageInDays <= 30) {
        return VaccineStatus.upcoming;
      } else {
        return VaccineStatus.future;
      }
    }

    // Birth Vaccines (Day 0)
    final birthDueDate = calculateDueDate(0);
    final birthStatus = determineStatus(birthDueDate, ageInDays, 0);
    schedule.addAll([
      VaccineSchedule(
        name: 'BCG',
        description: 'Tuberculosis vaccine',
        recommendedAge: 'At Birth',
        dueDate: birthDueDate,
        status: birthStatus,
        completedDate: birthStatus == VaccineStatus.completed
            ? birthDueDate
            : null,
      ),
      VaccineSchedule(
        name: 'Hepatitis B 1',
        description: 'First dose - Hepatitis B',
        recommendedAge: 'At Birth',
        dueDate: birthDueDate,
        status: birthStatus,
        completedDate: birthStatus == VaccineStatus.completed
            ? birthDueDate
            : null,
      ),
      VaccineSchedule(
        name: 'OPV 0',
        description: 'Oral Polio Vaccine - Birth dose',
        recommendedAge: 'At Birth',
        dueDate: birthDueDate,
        status: birthStatus,
        completedDate: birthStatus == VaccineStatus.completed
            ? birthDueDate
            : null,
      ),
    ]);

    // 6 Weeks (42 days)
    final sixWeeksDueDate = calculateDueDate(42);
    final sixWeeksStatus = determineStatus(sixWeeksDueDate, ageInDays, 42);
    schedule.addAll([
      VaccineSchedule(
        name: 'DTwP 1',
        description: 'Diphtheria, Tetanus, Pertussis - Dose 1',
        recommendedAge: '6 Weeks',
        dueDate: sixWeeksDueDate,
        status: sixWeeksStatus,
        completedDate: sixWeeksStatus == VaccineStatus.completed
            ? sixWeeksDueDate
            : null,
      ),
      VaccineSchedule(
        name: 'Hib 1',
        description: 'Haemophilus influenzae type B - Dose 1',
        recommendedAge: '6 Weeks',
        dueDate: sixWeeksDueDate,
        status: sixWeeksStatus,
        completedDate: sixWeeksStatus == VaccineStatus.completed
            ? sixWeeksDueDate
            : null,
      ),
      VaccineSchedule(
        name: 'IPV 1',
        description: 'Inactivated Polio Vaccine - Dose 1',
        recommendedAge: '6 Weeks',
        dueDate: sixWeeksDueDate,
        status: sixWeeksStatus,
        completedDate: sixWeeksStatus == VaccineStatus.completed
            ? sixWeeksDueDate
            : null,
      ),
      VaccineSchedule(
        name: 'Hepatitis B 2',
        description: 'Second dose - Hepatitis B',
        recommendedAge: '6 Weeks',
        dueDate: sixWeeksDueDate,
        status: sixWeeksStatus,
        completedDate: sixWeeksStatus == VaccineStatus.completed
            ? sixWeeksDueDate
            : null,
      ),
      VaccineSchedule(
        name: 'Rotavirus 1',
        description: 'Rotavirus vaccine - Dose 1',
        recommendedAge: '6 Weeks',
        dueDate: sixWeeksDueDate,
        status: sixWeeksStatus,
        completedDate: sixWeeksStatus == VaccineStatus.completed
            ? sixWeeksDueDate
            : null,
      ),
      VaccineSchedule(
        name: 'PCV 1',
        description: 'Pneumococcal conjugate - Dose 1',
        recommendedAge: '6 Weeks',
        dueDate: sixWeeksDueDate,
        status: sixWeeksStatus,
        completedDate: sixWeeksStatus == VaccineStatus.completed
            ? sixWeeksDueDate
            : null,
      ),
    ]);

    // 10 Weeks (70 days)
    final tenWeeksDueDate = calculateDueDate(70);
    final tenWeeksStatus = determineStatus(tenWeeksDueDate, ageInDays, 70);
    schedule.addAll([
      VaccineSchedule(
        name: 'DTwP 2',
        description: 'Diphtheria, Tetanus, Pertussis - Dose 2',
        recommendedAge: '10 Weeks',
        dueDate: tenWeeksDueDate,
        status: tenWeeksStatus,
        completedDate: tenWeeksStatus == VaccineStatus.completed
            ? tenWeeksDueDate
            : null,
      ),
      VaccineSchedule(
        name: 'Hib 2',
        description: 'Haemophilus influenzae type B - Dose 2',
        recommendedAge: '10 Weeks',
        dueDate: tenWeeksDueDate,
        status: tenWeeksStatus,
        completedDate: tenWeeksStatus == VaccineStatus.completed
            ? tenWeeksDueDate
            : null,
      ),
      VaccineSchedule(
        name: 'IPV 2',
        description: 'Inactivated Polio Vaccine - Dose 2',
        recommendedAge: '10 Weeks',
        dueDate: tenWeeksDueDate,
        status: tenWeeksStatus,
        completedDate: tenWeeksStatus == VaccineStatus.completed
            ? tenWeeksDueDate
            : null,
      ),
      VaccineSchedule(
        name: 'Rotavirus 2',
        description: 'Rotavirus vaccine - Dose 2',
        recommendedAge: '10 Weeks',
        dueDate: tenWeeksDueDate,
        status: tenWeeksStatus,
        completedDate: tenWeeksStatus == VaccineStatus.completed
            ? tenWeeksDueDate
            : null,
      ),
    ]);

    // 14 Weeks (98 days)
    final fourteenWeeksDueDate = calculateDueDate(98);
    final fourteenWeeksStatus = determineStatus(
      fourteenWeeksDueDate,
      ageInDays,
      98,
    );
    schedule.addAll([
      VaccineSchedule(
        name: 'DTwP 3',
        description: 'Diphtheria, Tetanus, Pertussis - Dose 3',
        recommendedAge: '14 Weeks',
        dueDate: fourteenWeeksDueDate,
        status: fourteenWeeksStatus,
        completedDate: fourteenWeeksStatus == VaccineStatus.completed
            ? fourteenWeeksDueDate
            : null,
      ),
      VaccineSchedule(
        name: 'Hib 3',
        description: 'Haemophilus influenzae type B - Dose 3',
        recommendedAge: '14 Weeks',
        dueDate: fourteenWeeksDueDate,
        status: fourteenWeeksStatus,
        completedDate: fourteenWeeksStatus == VaccineStatus.completed
            ? fourteenWeeksDueDate
            : null,
      ),
      VaccineSchedule(
        name: 'IPV 3',
        description: 'Inactivated Polio Vaccine - Dose 3',
        recommendedAge: '14 Weeks',
        dueDate: fourteenWeeksDueDate,
        status: fourteenWeeksStatus,
        completedDate: fourteenWeeksStatus == VaccineStatus.completed
            ? fourteenWeeksDueDate
            : null,
      ),
      VaccineSchedule(
        name: 'Rotavirus 3',
        description: 'Rotavirus vaccine - Dose 3',
        recommendedAge: '14 Weeks',
        dueDate: fourteenWeeksDueDate,
        status: fourteenWeeksStatus,
        completedDate: fourteenWeeksStatus == VaccineStatus.completed
            ? fourteenWeeksDueDate
            : null,
      ),
      VaccineSchedule(
        name: 'PCV 2',
        description: 'Pneumococcal conjugate - Dose 2',
        recommendedAge: '14 Weeks',
        dueDate: fourteenWeeksDueDate,
        status: fourteenWeeksStatus,
        completedDate: fourteenWeeksStatus == VaccineStatus.completed
            ? fourteenWeeksDueDate
            : null,
      ),
    ]);

    // 6 Months (180 days)
    final sixMonthsDueDate = calculateDueDate(180);
    final sixMonthsStatus = determineStatus(sixMonthsDueDate, ageInDays, 180);
    schedule.add(
      VaccineSchedule(
        name: 'Influenza 1',
        description: 'Seasonal Flu Vaccine - First dose',
        recommendedAge: '6 Months',
        dueDate: sixMonthsDueDate,
        status: sixMonthsStatus,
        completedDate: sixMonthsStatus == VaccineStatus.completed
            ? sixMonthsDueDate
            : null,
      ),
    );

    // 9 Months (270 days)
    final nineMonthsDueDate = calculateDueDate(270);
    final nineMonthsStatus = determineStatus(nineMonthsDueDate, ageInDays, 270);
    schedule.addAll([
      VaccineSchedule(
        name: 'MMR 1',
        description: 'Measles, Mumps, Rubella - Dose 1',
        recommendedAge: '9 Months',
        dueDate: nineMonthsDueDate,
        status: nineMonthsStatus,
        completedDate: nineMonthsStatus == VaccineStatus.completed
            ? nineMonthsDueDate
            : null,
      ),
      VaccineSchedule(
        name: 'Typhoid Conjugate',
        description: 'Typhoid vaccine',
        recommendedAge: '9 Months',
        dueDate: nineMonthsDueDate,
        status: nineMonthsStatus,
        completedDate: nineMonthsStatus == VaccineStatus.completed
            ? nineMonthsDueDate
            : null,
      ),
    ]);

    // 12 Months (365 days)
    final twelveMonthsDueDate = calculateDueDate(365);
    final twelveMonthsStatus = determineStatus(
      twelveMonthsDueDate,
      ageInDays,
      365,
    );
    schedule.add(
      VaccineSchedule(
        name: 'Hepatitis A 1',
        description: 'Hepatitis A - Dose 1',
        recommendedAge: '12 Months',
        dueDate: twelveMonthsDueDate,
        status: twelveMonthsStatus,
        completedDate: twelveMonthsStatus == VaccineStatus.completed
            ? twelveMonthsDueDate
            : null,
      ),
    );

    // 15 Months (450 days)
    final fifteenMonthsDueDate = calculateDueDate(450);
    final fifteenMonthsStatus = determineStatus(
      fifteenMonthsDueDate,
      ageInDays,
      450,
    );
    schedule.addAll([
      VaccineSchedule(
        name: 'MMR 2',
        description: 'Measles, Mumps, Rubella - Dose 2',
        recommendedAge: '15 Months',
        dueDate: fifteenMonthsDueDate,
        status: fifteenMonthsStatus,
        completedDate: fifteenMonthsStatus == VaccineStatus.completed
            ? fifteenMonthsDueDate
            : null,
      ),
      VaccineSchedule(
        name: 'PCV Booster',
        description: 'Pneumococcal conjugate - Booster',
        recommendedAge: '15 Months',
        dueDate: fifteenMonthsDueDate,
        status: fifteenMonthsStatus,
        completedDate: fifteenMonthsStatus == VaccineStatus.completed
            ? fifteenMonthsDueDate
            : null,
      ),
    ]);

    // 18 Months (540 days)
    final eighteenMonthsDueDate = calculateDueDate(540);
    final eighteenMonthsStatus = determineStatus(
      eighteenMonthsDueDate,
      ageInDays,
      540,
    );
    schedule.addAll([
      VaccineSchedule(
        name: 'DTwP Booster 1',
        description: 'Diphtheria, Tetanus, Pertussis - First booster',
        recommendedAge: '18 Months',
        dueDate: eighteenMonthsDueDate,
        status: eighteenMonthsStatus,
        completedDate: eighteenMonthsStatus == VaccineStatus.completed
            ? eighteenMonthsDueDate
            : null,
      ),
      VaccineSchedule(
        name: 'IPV Booster 1',
        description: 'Inactivated Polio Vaccine - First booster',
        recommendedAge: '18 Months',
        dueDate: eighteenMonthsDueDate,
        status: eighteenMonthsStatus,
        completedDate: eighteenMonthsStatus == VaccineStatus.completed
            ? eighteenMonthsDueDate
            : null,
      ),
    ]);

    return schedule;
  }
}

// Vaccine Schedule Model
class VaccineSchedule {
  final String name;
  final String description;
  final String recommendedAge;
  final DateTime dueDate;
  final VaccineStatus status;
  final DateTime? completedDate;

  VaccineSchedule({
    required this.name,
    required this.description,
    required this.recommendedAge,
    required this.dueDate,
    required this.status,
    this.completedDate,
  });
}

// Vaccine Status Enum
enum VaccineStatus { dueNow, upcoming, completed, future, overdue }

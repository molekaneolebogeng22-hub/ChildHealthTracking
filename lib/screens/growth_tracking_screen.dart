import 'package:flutter/material.dart';

class GrowthTrackingScreen extends StatefulWidget {
  final Map<String, dynamic> childData;

  const GrowthTrackingScreen({super.key, required this.childData});

  @override
  State<GrowthTrackingScreen> createState() => _GrowthTrackingScreenState();
}

class _GrowthTrackingScreenState extends State<GrowthTrackingScreen> {
  List<GrowthRecord> growthRecords = [];

  @override
  void initState() {
    super.initState();
    _initializeGrowthRecords();
  }

  void _initializeGrowthRecords() {
    // Add birth record from registration data
    final birthWeight = widget.childData['birthWeight'];
    final birthLength = widget.childData['birthLength'];
    final dateOfBirth = _parseDateOfBirth(widget.childData['dateOfBirth']);

    debugPrint('🔍 Initializing growth records...');
    debugPrint('Birth Weight: $birthWeight (${birthWeight.runtimeType})');
    debugPrint('Birth Length: $birthLength (${birthLength.runtimeType})');
    debugPrint('Date of Birth: $dateOfBirth');

    if (birthWeight != null && birthLength != null && dateOfBirth != null) {
      try {
        final weight = double.parse(birthWeight.toString());
        final height = double.parse(birthLength.toString());

        growthRecords.add(
          GrowthRecord(
            date: dateOfBirth,
            weight: weight,
            height: height,
            headCircumference: 35.0, // Default average for newborns
            ageInMonths: 0,
          ),
        );
        debugPrint('✅ Birth record added successfully');
      } catch (e) {
        debugPrint('❌ Error parsing birth measurements: $e');
      }
    } else {
      debugPrint(
        '⚠️ Missing birth data - Weight: $birthWeight, Length: $birthLength, DOB: $dateOfBirth',
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final childName = widget.childData['name'] ?? 'Child';

    return DefaultTabController(
      length: 3,
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 0,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.blue, size: 28),
            onPressed: () => Navigator.pop(context),
          ),
          title: Text(
            "$childName - Growth",
            style: const TextStyle(
              color: Colors.black,
              fontWeight: FontWeight.bold,
            ),
          ),
          centerTitle: true,
          bottom: const TabBar(
            labelColor: Colors.blue,
            unselectedLabelColor: Colors.grey,
            indicatorColor: Colors.blue,
            tabs: [
              Tab(text: 'Overview'),
              Tab(text: 'Charts'),
              Tab(text: 'Standards'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            _buildOverviewTab(),
            _buildChartsTab(),
            _buildStandardsTab(),
          ],
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: _addNewGrowthRecord,
          backgroundColor: Colors.blue,
          child: const Icon(Icons.add, color: Colors.white),
        ),
      ),
    );
  }

  Widget _buildOverviewTab() {
    final latestRecord = growthRecords.isNotEmpty ? growthRecords.last : null;
    final birthRecord = growthRecords.isNotEmpty ? growthRecords.first : null;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Current Measurements
          if (latestRecord != null) ...[
            _buildSectionHeader('Current Measurements'),
            _buildMeasurementCard(latestRecord),
            const SizedBox(height: 16),
          ],

          // Birth Information
          if (birthRecord != null) ...[
            _buildSectionHeader('Birth Information'),
            Card(
              elevation: 2,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    _buildMeasurementRow('Weight', '${birthRecord.weight} kg'),
                    _buildMeasurementRow('Length', '${birthRecord.height} cm'),
                    _buildMeasurementRow(
                      'Head Circumference',
                      '${birthRecord.headCircumference} cm',
                    ),
                    _buildMeasurementRow('Date', _formatDate(birthRecord.date)),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
          ],

          // Growth History
          _buildSectionHeader('Growth History'),
          if (growthRecords.isEmpty)
            const Padding(
              padding: EdgeInsets.all(16),
              child: Text(
                'No growth records yet. Add your first measurement!',
                style: TextStyle(color: Colors.grey),
                textAlign: TextAlign.center,
              ),
            )
          else
            Column(
              children: growthRecords.reversed
                  .map(
                    (record) => Card(
                      elevation: 1,
                      margin: const EdgeInsets.only(bottom: 8),
                      child: ListTile(
                        leading: const Icon(
                          Icons.auto_graph,
                          color: Colors.blue,
                        ),
                        title: Text(
                          '${record.weight} kg • ${record.height} cm',
                        ),
                        subtitle: Text(
                          '${record.ageInMonths} months • ${_formatDate(record.date)}',
                        ),
                        trailing: Text(
                          'HC: ${record.headCircumference} cm',
                          style: const TextStyle(fontSize: 12),
                        ),
                      ),
                    ),
                  )
                  .toList(),
            ),

          // Add extra padding at the bottom to prevent overflow
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _buildChartsTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildSectionHeader('Weight Progress'),
          _buildSimpleChart(
            'Weight',
            'kg',
            growthRecords.map((r) => r.weight).toList(),
          ),
          const SizedBox(height: 24),

          _buildSectionHeader('Height Progress'),
          _buildSimpleChart(
            'Height',
            'cm',
            growthRecords.map((r) => r.height).toList(),
          ),
          const SizedBox(height: 24),

          _buildSectionHeader('Head Circumference'),
          _buildSimpleChart(
            'Head Circumference',
            'cm',
            growthRecords.map((r) => r.headCircumference).toList(),
          ),

          // Add extra padding at the bottom to prevent overflow
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _buildStandardsTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildSectionHeader('WHO Growth Standards'),

          _buildStandardCard(
            'Weight-for-Age',
            'Compares your child\'s weight with international standards for their age',
            Icons.monitor_weight,
          ),
          const SizedBox(height: 12),

          _buildStandardCard(
            'Height-for-Age',
            'Measures linear growth and identifies stunting or exceptional growth',
            Icons.straighten,
          ),
          const SizedBox(height: 12),

          _buildStandardCard(
            'Head Circumference',
            'Monitors brain growth and development patterns',
            Icons.psychology,
          ),
          const SizedBox(height: 12),

          _buildStandardCard(
            'BMI-for-Age',
            'Assesses weight relative to height for age',
            Icons.calculate,
          ),

          // Add extra padding at the bottom to prevent overflow
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _buildMeasurementCard(GrowthRecord record) {
    return Card(
      elevation: 3,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildMeasurementCircle(
                  'Weight',
                  '${record.weight} kg',
                  Colors.blue,
                ),
                _buildMeasurementCircle(
                  'Height',
                  '${record.height} cm',
                  Colors.green,
                ),
                _buildMeasurementCircle(
                  'Head',
                  '${record.headCircumference} cm',
                  Colors.orange,
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              'Recorded on ${_formatDate(record.date)} • ${record.ageInMonths} months',
              style: const TextStyle(color: Colors.grey, fontSize: 12),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMeasurementCircle(String label, String value, Color color) {
    return Column(
      children: [
        Container(
          width: 60,
          height: 60,
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            shape: BoxShape.circle,
            border: Border.all(color: color, width: 2),
          ),
          child: Center(
            child: Text(
              value.split(' ')[0],
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: const TextStyle(fontSize: 12),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }

  Widget _buildSimpleChart(String title, String unit, List<double> values) {
    if (values.length < 2) {
      return Card(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Text(
            'Add more measurements to see $title chart',
            style: const TextStyle(color: Colors.grey),
            textAlign: TextAlign.center,
          ),
        ),
      );
    }

    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '$title ($unit)',
              style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
            ),
            const SizedBox(height: 16),
            SizedBox(
              height: 150,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: values.length,
                itemBuilder: (context, index) {
                  final maxValue = values.reduce((a, b) => a > b ? a : b);
                  final minValue = values.reduce((a, b) => a < b ? a : b);
                  final range = maxValue - minValue;

                  // Calculate height with better scaling
                  double barHeight;
                  if (range == 0) {
                    barHeight = 60;
                  } else {
                    barHeight = ((values[index] - minValue) / range) * 90 + 20;
                  }

                  return Container(
                    width: 50,
                    margin: const EdgeInsets.only(right: 12),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          values[index].toStringAsFixed(1),
                          style: const TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 6),
                        Container(
                          width: 30,
                          height: barHeight,
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.bottomCenter,
                              end: Alignment.topCenter,
                              colors: [
                                Colors.blue.shade700,
                                Colors.blue.shade300,
                              ],
                            ),
                            borderRadius: const BorderRadius.vertical(
                              top: Radius.circular(6),
                            ),
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          '${index + 1}',
                          style: const TextStyle(
                            fontSize: 10,
                            color: Colors.grey,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStandardCard(String title, String description, IconData icon) {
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
                    description,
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

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
          color: Colors.black87,
        ),
      ),
    );
  }

  Widget _buildMeasurementRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(fontWeight: FontWeight.w500)),
          Text(value),
        ],
      ),
    );
  }

  void _addNewGrowthRecord() async {
    final result = await showDialog<GrowthRecord>(
      context: context,
      builder: (context) => AddGrowthRecordDialog(
        currentAge: growthRecords.isNotEmpty
            ? growthRecords.last.ageInMonths + 1
            : 0,
      ),
    );

    if (result != null) {
      setState(() {
        growthRecords.add(result);
      });
    }
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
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

class GrowthRecord {
  final DateTime date;
  final double weight;
  final double height;
  final double headCircumference;
  final int ageInMonths;

  GrowthRecord({
    required this.date,
    required this.weight,
    required this.height,
    required this.headCircumference,
    required this.ageInMonths,
  });
}

class AddGrowthRecordDialog extends StatefulWidget {
  final int currentAge;

  const AddGrowthRecordDialog({super.key, required this.currentAge});

  @override
  State<AddGrowthRecordDialog> createState() => _AddGrowthRecordDialogState();
}

class _AddGrowthRecordDialogState extends State<AddGrowthRecordDialog> {
  final TextEditingController weightController = TextEditingController();
  final TextEditingController heightController = TextEditingController();
  final TextEditingController headController = TextEditingController();
  DateTime selectedDate = DateTime.now();

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'Add Growth Record',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            TextField(
              controller: weightController,
              decoration: const InputDecoration(
                labelText: 'Weight (kg)',
                prefixIcon: Icon(Icons.monitor_weight),
                border: OutlineInputBorder(),
              ),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 12),
            TextField(
              controller: heightController,
              decoration: const InputDecoration(
                labelText: 'Height (cm)',
                prefixIcon: Icon(Icons.straighten),
                border: OutlineInputBorder(),
              ),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 12),
            TextField(
              controller: headController,
              decoration: const InputDecoration(
                labelText: 'Head Circumference (cm)',
                prefixIcon: Icon(Icons.psychology),
                border: OutlineInputBorder(),
              ),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 12),
            ListTile(
              leading: const Icon(Icons.calendar_today),
              title: const Text('Measurement Date'),
              subtitle: Text(_formatDate(selectedDate)),
              onTap: () async {
                final date = await showDatePicker(
                  context: context,
                  initialDate: selectedDate,
                  firstDate: DateTime(2020),
                  lastDate: DateTime.now(),
                );
                if (date != null) {
                  setState(() {
                    selectedDate = date;
                  });
                }
              },
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                Expanded(
                  child: TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text('Cancel'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    onPressed: _saveRecord,
                    child: const Text('Save'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _saveRecord() {
    final weight = double.tryParse(weightController.text);
    final height = double.tryParse(heightController.text);
    final head = double.tryParse(headController.text);

    if (weight == null || height == null || head == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter valid numbers')),
      );
      return;
    }

    final record = GrowthRecord(
      date: selectedDate,
      weight: weight,
      height: height,
      headCircumference: head,
      ageInMonths: widget.currentAge,
    );

    Navigator.pop(context, record);
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }
}

import 'package:flutter/material.dart';

class GrowthScreen extends StatefulWidget {
  final Map<String, dynamic>? child;

  const GrowthScreen({super.key, this.child});

  @override
  _GrowthScreenState createState() => _GrowthScreenState();
}

class _GrowthScreenState extends State<GrowthScreen> {
  Color primaryBlue = const Color(0xFF4A90E2);
  Color accentMint = const Color(0xFFA8E6CF);
  Color textWhite = const Color(0xFFFFFFFF);

  List<Map<String, dynamic>> growthRecords = [];
  final List<String> _measurementTypes = [
    'Weight',
    'Height',
    'Head Circumference',
    'BMI',
  ];

  // Controllers for adding new records
  final _weightController = TextEditingController();
  final _heightController = TextEditingController();
  final _headCircumferenceController = TextEditingController();
  final _notesController = TextEditingController();
  DateTime? _selectedDate;
  String _selectedType = 'Weight';

  @override
  void initState() {
    super.initState();
    _initializeGrowthData();
  }

  void _initializeGrowthData() {
    // Clear existing records
    growthRecords.clear();

    // Add growth data from child registration if available
    if (widget.child != null) {
      final child = widget.child!;

      // DEBUG: Print all child data to see what's available
      print('=== CHILD DATA FOR GROWTH ===');
      child.forEach((key, value) {
        print('$key: $value (${value.runtimeType})');
      });
      print('============================');

      // Handle birth weight and length from registration
      _addBirthMeasurements(child);
    }

    // Add some sample growth records for demonstration
    growthRecords.addAll([
      {
        'date': DateTime.now().subtract(const Duration(days: 60)),
        'type': 'Weight',
        'value': '8.2',
        'unit': 'kg',
        'notes': 'Routine checkup - good growth',
        'source': 'manual',
      },
      {
        'date': DateTime.now().subtract(const Duration(days: 60)),
        'type': 'Height',
        'value': '68',
        'unit': 'cm',
        'notes': 'Routine checkup - good growth',
        'source': 'manual',
      },
      {
        'date': DateTime.now().subtract(const Duration(days: 120)),
        'type': 'Weight',
        'value': '7.5',
        'unit': 'kg',
        'notes': 'Follow-up appointment',
        'source': 'manual',
      },
      {
        'date': DateTime.now().subtract(const Duration(days: 120)),
        'type': 'Height',
        'value': '65',
        'unit': 'cm',
        'notes': 'Follow-up appointment',
        'source': 'manual',
      },
    ]);

    // DEBUG: Print final records
    print('=== GROWTH RECORDS CREATED ===');
    print('Total records: ${growthRecords.length}');
    for (var record in growthRecords) {
      print(
        ' - ${record['type']}: ${record['value']}${record['unit']} (${record['source']})',
      );
    }
    print('==============================');

    // Sort records by date (newest first)
    if (growthRecords.isNotEmpty) {
      growthRecords.sort((a, b) => b['date'].compareTo(a['date']));
    }
  }

  void _addBirthMeasurements(Map<String, dynamic> child) {
    try {
      var birthWeight = child['birthWeight'];
      var birthLength = child['birthLength'];
      var birthHeadCircumference = child['birthHeadCircumference'];

      // Add birth weight if available
      if (birthWeight != null) {
        growthRecords.add({
          'date': _getDateFromChild(child),
          'type': 'Weight',
          'value': birthWeight.toString(),
          'unit': 'kg',
          'notes': 'Birth weight',
          'source': 'registration',
        });
      }

      // Add birth length/height if available
      if (birthLength != null) {
        growthRecords.add({
          'date': _getDateFromChild(child),
          'type': 'Height',
          'value': birthLength.toString(),
          'unit': 'cm',
          'notes': 'Birth length',
          'source': 'registration',
        });
      }

      // Add birth head circumference if available
      if (birthHeadCircumference != null) {
        growthRecords.add({
          'date': _getDateFromChild(child),
          'type': 'Head Circumference',
          'value': birthHeadCircumference.toString(),
          'unit': 'cm',
          'notes': 'Birth head circumference',
          'source': 'registration',
        });
      }
    } catch (e) {
      print('Error adding birth measurements: $e');
    }
  }

  DateTime _getDateFromChild(Map<String, dynamic> child) {
    try {
      // Try to get date from various possible field names
      var date =
          child['dateOfBirth'] ??
          child['dob'] ??
          child['birthDate'] ??
          DateTime.now();

      // If it's a string, try to parse it
      if (date is String) {
        return DateTime.parse(date);
      }

      // If it's already a DateTime, return it
      if (date is DateTime) {
        return date;
      }

      // Fallback to current date
      return DateTime.now();
    } catch (e) {
      print('Error parsing date: $e');
      return DateTime.now();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: primaryBlue, size: 28),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          widget.child != null
              ? '${widget.child!['name']} - Growth Tracking'
              : 'Growth Tracking',
          style: const TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.add, color: primaryBlue, size: 26),
            onPressed: _showAddGrowthRecordDialog,
          ),
        ],
      ),
      body: Column(
        children: [
          // Summary Cards
          _buildSummaryCards(),

          // Growth Charts Section
          _buildGrowthCharts(),

          // Growth Records List
          Expanded(child: _buildGrowthRecordsList()),
        ],
      ),
    );
  }

  Widget _buildSummaryCards() {
    final totalRecords = growthRecords.length;
    final registrationRecords = growthRecords
        .where((record) => record['source'] == 'registration')
        .length;
    final weightRecords = growthRecords
        .where((record) => record['type'] == 'Weight')
        .length;
    final heightRecords = growthRecords
        .where((record) => record['type'] == 'Height')
        .length;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        border: Border.all(color: Colors.grey[300]!),
      ),
      child: Row(
        children: [
          Expanded(
            child: _buildSummaryCard(
              'Total Records',
              totalRecords.toString(),
              Icons.assessment,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: _buildSummaryCard(
              'From Birth',
              registrationRecords.toString(),
              Icons.child_care,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: _buildSummaryCard(
              'Weight',
              weightRecords.toString(),
              Icons.monitor_weight,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: _buildSummaryCard(
              'Height',
              heightRecords.toString(),
              Icons.straighten,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSummaryCard(String title, String value, IconData icon) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey[300]!),
      ),
      child: Column(
        children: [
          Icon(icon, color: primaryBlue, size: 20),
          const SizedBox(height: 8),
          Text(
            value,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: primaryBlue,
            ),
          ),
          Text(
            title,
            style: const TextStyle(fontSize: 10, color: Colors.grey),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildGrowthCharts() {
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey[300]!),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Growth Charts',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: _buildChartPlaceholder(
                  'Weight Progress',
                  Icons.monitor_weight,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildChartPlaceholder(
                  'Height Progress',
                  Icons.straighten,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildChartPlaceholder(String title, IconData icon) {
    return Container(
      height: 120,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey[300]!),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 32, color: Colors.grey[400]),
          const SizedBox(height: 8),
          Text(
            title,
            style: TextStyle(
              fontSize: 12,
              color: Colors.grey[600],
              fontWeight: FontWeight.bold,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 4),
          Text(
            'Chart will appear here',
            style: TextStyle(fontSize: 10, color: Colors.grey[500]),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildGrowthRecordsList() {
    if (growthRecords.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.assessment, size: 64, color: Colors.grey[400]),
            const SizedBox(height: 16),
            const Text(
              'No Growth Records',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.grey,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Add growth measurements to track your child\'s development',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.grey),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: growthRecords.length,
      itemBuilder: (context, index) {
        final record = growthRecords[index];
        return _buildGrowthRecordCard(record, index);
      },
    );
  }

  Widget _buildGrowthRecordCard(Map<String, dynamic> record, int index) {
    final bool isFromRegistration = record['source'] == 'registration';

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey[300]!),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header with date and type
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: _getTypeColor(record['type']).withOpacity(0.1),
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(12),
                topRight: Radius.circular(12),
              ),
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: _getTypeColor(record['type']),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(
                    record['type'],
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const Spacer(),
                Text(
                  _formatDate(record['date']),
                  style: TextStyle(color: Colors.grey[600], fontSize: 12),
                ),
                if (isFromRegistration) ...[
                  const SizedBox(width: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 6,
                      vertical: 2,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.green.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Text(
                      'From Birth',
                      style: TextStyle(
                        color: Colors.green[700],
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),

          // Record details
          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                // Measurement value
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    color: _getTypeColor(record['type']).withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Column(
                    children: [
                      Text(
                        record['value'],
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: _getTypeColor(record['type']),
                        ),
                      ),
                      Text(
                        record['unit'],
                        style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 16),

                // Notes and details
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (record['notes'] != null && record['notes'].isNotEmpty)
                        Text(
                          record['notes'],
                          style: TextStyle(
                            color: Colors.grey[700],
                            fontSize: 14,
                          ),
                        ),
                      if (isFromRegistration)
                        Text(
                          'Recorded at birth',
                          style: TextStyle(
                            color: Colors.green[600],
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Helper methods for colors and formatting
  Color _getTypeColor(String type) {
    switch (type) {
      case 'Weight':
        return Colors.blue;
      case 'Height':
        return Colors.green;
      case 'Head Circumference':
        return Colors.orange;
      case 'BMI':
        return Colors.purple;
      default:
        return Colors.grey;
    }
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }

  // Add new growth record dialog
  void _showAddGrowthRecordDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return StatefulBuilder(
          builder: (context, setState) {
            return AlertDialog(
              title: const Text('Add Growth Record'),
              content: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Date Picker
                    GestureDetector(
                      onTap: () => _selectDate(setState),
                      child: AbsorbPointer(
                        child: TextField(
                          decoration: InputDecoration(
                            labelText: 'Date',
                            prefixIcon: Icon(
                              Icons.calendar_today,
                              color: primaryBlue,
                            ),
                            hintText: _selectedDate != null
                                ? _formatDate(_selectedDate!)
                                : 'Select date',
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Type Dropdown
                    DropdownButtonFormField<String>(
                      initialValue: _selectedType,
                      decoration: const InputDecoration(
                        labelText: 'Measurement Type',
                      ),
                      items: _measurementTypes.map((type) {
                        return DropdownMenuItem(value: type, child: Text(type));
                      }).toList(),
                      onChanged: (value) {
                        setState(() {
                          _selectedType = value!;
                        });
                      },
                    ),
                    const SizedBox(height: 16),

                    // Value input based on type
                    if (_selectedType == 'Weight')
                      TextField(
                        controller: _weightController,
                        keyboardType: TextInputType.number,
                        decoration: const InputDecoration(
                          labelText: 'Weight',
                          hintText: 'e.g., 8.5',
                          suffixText: 'kg',
                        ),
                      )
                    else if (_selectedType == 'Height')
                      TextField(
                        controller: _heightController,
                        keyboardType: TextInputType.number,
                        decoration: const InputDecoration(
                          labelText: 'Height',
                          hintText: 'e.g., 70',
                          suffixText: 'cm',
                        ),
                      )
                    else if (_selectedType == 'Head Circumference')
                      TextField(
                        controller: _headCircumferenceController,
                        keyboardType: TextInputType.number,
                        decoration: const InputDecoration(
                          labelText: 'Head Circumference',
                          hintText: 'e.g., 45',
                          suffixText: 'cm',
                        ),
                      ),

                    const SizedBox(height: 16),

                    // Notes
                    TextField(
                      controller: _notesController,
                      maxLines: 3,
                      decoration: const InputDecoration(
                        labelText: 'Notes',
                        hintText: 'Additional information or observations',
                      ),
                    ),
                  ],
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Cancel'),
                ),
                ElevatedButton(
                  onPressed: _saveGrowthRecord,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primaryBlue,
                    foregroundColor: textWhite,
                  ),
                  child: const Text('Save Record'),
                ),
              ],
            );
          },
        );
      },
    );
  }

  Future<void> _selectDate(StateSetter setState) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
    );

    if (picked != null && picked != _selectedDate) {
      setState(() {
        _selectedDate = picked;
      });
    }
  }

  void _saveGrowthRecord() {
    String value = '';
    String unit = '';

    // Get value and unit based on measurement type
    switch (_selectedType) {
      case 'Weight':
        if (_weightController.text.isEmpty) {
          _showError('Please enter weight');
          return;
        }
        value = _weightController.text;
        unit = 'kg';
        break;
      case 'Height':
        if (_heightController.text.isEmpty) {
          _showError('Please enter height');
          return;
        }
        value = _heightController.text;
        unit = 'cm';
        break;
      case 'Head Circumference':
        if (_headCircumferenceController.text.isEmpty) {
          _showError('Please enter head circumference');
          return;
        }
        value = _headCircumferenceController.text;
        unit = 'cm';
        break;
    }

    if (_selectedDate == null) {
      _showError('Please select a date');
      return;
    }

    final newRecord = {
      'date': _selectedDate!,
      'type': _selectedType,
      'value': value,
      'unit': unit,
      'notes': _notesController.text,
      'source': 'manual',
    };

    setState(() {
      growthRecords.insert(0, newRecord);
      growthRecords.sort((a, b) => b['date'].compareTo(a['date']));
    });

    // Clear controllers
    _weightController.clear();
    _heightController.clear();
    _headCircumferenceController.clear();
    _notesController.clear();
    _selectedDate = null;
    _selectedType = 'Weight';

    Navigator.pop(context);

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Growth record added successfully'),
        backgroundColor: Colors.green,
      ),
    );
  }

  void _showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), backgroundColor: Colors.red),
    );
  }

  @override
  void dispose() {
    _weightController.dispose();
    _heightController.dispose();
    _headCircumferenceController.dispose();
    _notesController.dispose();
    super.dispose();
  }
}

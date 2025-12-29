import 'package:flutter/material.dart';

class ChildRegistrationScreen extends StatefulWidget {
  const ChildRegistrationScreen({super.key});

  @override
  _ChildRegistrationScreenState createState() =>
      _ChildRegistrationScreenState();
}

class _ChildRegistrationScreenState extends State<ChildRegistrationScreen> {
  Color primaryBlue = Color(0xFF4A90E2);
  Color accentMint = Color(0xFFA8E6CF);
  Color textWhite = Color(0xFFFFFFFF);

  // Child information fields
  final _childNameController = TextEditingController();
  final _guardianNameController = TextEditingController();
  final _contactNumberController = TextEditingController();
  final _birthWeightController = TextEditingController();
  final _birthLengthController = TextEditingController();
  String _childGender = 'Male';
  DateTime? _selectedDate;

  // Health History Options
  List<String> _selectedHealthConditions = [];
  final List<String> _healthConditions = [
    'Asthma',
    'Allergies',
    'Diabetes',
    'Eczema',
    'Food Allergies',
    'Heart Conditions',
    'None',
  ];

  List<String> _selectedAllergies = [];
  final List<String> _commonAllergies = [
    'Penicillin',
    'Peanuts',
    'Dairy',
    'Eggs',
    'Shellfish',
    'Dust',
    'Pollen',
    'None',
  ];

  final _otherNotesController = TextEditingController();
  bool _isLoading = false;
  String? _errorMessage;

  @override
  Widget build(BuildContext context) {
    bool isFormValid =
        _childNameController.text.isNotEmpty &&
        _selectedDate != null &&
        _guardianNameController.text.isNotEmpty &&
        _contactNumberController.text.isNotEmpty;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: primaryBlue, size: 28),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Register Child',
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 10),

            // Header
            Text(
              'Child Information',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.grey[800],
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Add your child\'s details to start tracking their health records',
              style: TextStyle(color: Colors.grey[600], fontSize: 14),
            ),

            const SizedBox(height: 30),

            if (_errorMessage != null) ...[
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color(0xFFFFEBEE),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.red[300]!),
                ),
                child: Row(
                  children: [
                    const Icon(
                      Icons.error_outline,
                      color: Colors.red,
                      size: 24,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        _errorMessage!,
                        style: TextStyle(
                          color: Colors.red[700],
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
            ],

            // Child's Name
            _buildTextField(
              'Child\'s Full Name',
              Icons.person,
              _childNameController,
            ),
            const SizedBox(height: 20),

            // Date of Birth
            _buildDateOfBirthField(),
            const SizedBox(height: 20),

            // Gender
            _buildDropdownField(
              'Gender',
              ['Male', 'Female', 'Other'],
              _childGender,
              (value) {
                setState(() {
                  _childGender = value!;
                });
              },
            ),
            const SizedBox(height: 20),

            // Birth Weight and Length - NEW FIELDS
            _buildBirthMeasurementsSection(),
            const SizedBox(height: 20),

            // Guardian's Name
            _buildTextField(
              'Guardian\'s Name',
              Icons.supervised_user_circle,
              _guardianNameController,
            ),
            const SizedBox(height: 20),

            // Contact Number
            _buildTextField(
              'Contact Number',
              Icons.phone,
              _contactNumberController,
              TextInputType.phone,
            ),
            const SizedBox(height: 20),

            // Health History - Medical Conditions
            _buildHealthConditionsSection(),
            const SizedBox(height: 20),

            // Allergies
            _buildAllergiesSection(),
            const SizedBox(height: 20),

            // Additional Notes
            _buildAdditionalNotesField(),
            const SizedBox(height: 30),

            // Register Button
            SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton(
                onPressed: (isFormValid && !_isLoading) ? _registerChild : null,
                style: ElevatedButton.styleFrom(
                  backgroundColor: isFormValid ? primaryBlue : Colors.grey[300],
                  foregroundColor: textWhite,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  elevation: 3,
                ),
                child: _isLoading
                    ? SizedBox(
                        height: 24,
                        width: 24,
                        child: CircularProgressIndicator(
                          strokeWidth: 3,
                          valueColor: AlwaysStoppedAnimation<Color>(textWhite),
                        ),
                      )
                    : const Text(
                        'Register Child',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
              ),
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  // NEW METHOD: Birth Measurements Section
  Widget _buildBirthMeasurementsSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Birth Measurements',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.grey[700],
            fontSize: 14,
          ),
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            // Birth Weight Field
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Birth Weight (kg)',
                    style: TextStyle(color: Colors.grey[600], fontSize: 12),
                  ),
                  const SizedBox(height: 4),
                  Container(
                    height: 56,
                    decoration: BoxDecoration(
                      color: Colors.grey[50],
                      border: Border.all(color: Colors.grey[300]!, width: 1.5),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: TextField(
                      controller: _birthWeightController,
                      keyboardType: const TextInputType.numberWithOptions(
                        decimal: true,
                      ),
                      decoration: InputDecoration(
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 16,
                        ),
                        border: InputBorder.none,
                        hintText: '3.5',
                        hintStyle: TextStyle(color: Colors.grey[500]),
                        prefixIcon: Icon(
                          Icons.monitor_weight,
                          color: primaryBlue,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            // Birth Length Field
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Birth Length (cm)',
                    style: TextStyle(color: Colors.grey[600], fontSize: 12),
                  ),
                  const SizedBox(height: 4),
                  Container(
                    height: 56,
                    decoration: BoxDecoration(
                      color: Colors.grey[50],
                      border: Border.all(color: Colors.grey[300]!, width: 1.5),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: TextField(
                      controller: _birthLengthController,
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 16,
                        ),
                        border: InputBorder.none,
                        hintText: '50',
                        hintStyle: TextStyle(color: Colors.grey[500]),
                        prefixIcon: Icon(Icons.straighten, color: primaryBlue),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 4),
        Text(
          'Optional - enter your child\'s measurements at birth',
          style: TextStyle(color: Colors.grey[500], fontSize: 12),
        ),
      ],
    );
  }

  Widget _buildTextField(
    String label,
    IconData icon,
    TextEditingController controller, [
    TextInputType? keyboardType,
  ]) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.grey[700],
            fontSize: 14,
          ),
        ),
        const SizedBox(height: 8),
        Container(
          height: 56,
          decoration: BoxDecoration(
            color: Colors.grey[50],
            border: Border.all(color: Colors.grey[300]!, width: 1.5),
            borderRadius: BorderRadius.circular(12),
          ),
          child: TextField(
            controller: controller,
            keyboardType: keyboardType,
            onChanged: (_) => setState(() {}),
            decoration: InputDecoration(
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 16,
              ),
              border: InputBorder.none,
              prefixIcon: Icon(icon, color: primaryBlue),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildDateOfBirthField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Date of Birth',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.grey[700],
            fontSize: 14,
          ),
        ),
        const SizedBox(height: 8),
        GestureDetector(
          onTap: _selectDate,
          child: Container(
            height: 56,
            decoration: BoxDecoration(
              color: Colors.grey[50],
              border: Border.all(color: Colors.grey[300]!, width: 1.5),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Icon(Icons.calendar_today, color: primaryBlue),
                ),
                Text(
                  _selectedDate != null
                      ? '${_selectedDate!.day}/${_selectedDate!.month}/${_selectedDate!.year}'
                      : 'Select date of birth',
                  style: TextStyle(
                    color: _selectedDate != null
                        ? Colors.grey[800]
                        : Colors.grey[500],
                    fontSize: 16,
                  ),
                ),
                const Spacer(),
                if (_selectedDate != null)
                  Text(
                    '(${_calculateAge(_selectedDate!)})',
                    style: TextStyle(
                      color: primaryBlue,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                const SizedBox(width: 16),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildHealthConditionsSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Medical Conditions (Select all that apply)',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.grey[700],
            fontSize: 14,
          ),
        ),
        const SizedBox(height: 8),
        Container(
          decoration: BoxDecoration(
            color: Colors.grey[50],
            border: Border.all(color: Colors.grey[300]!, width: 1.5),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            children: _healthConditions.map((condition) {
              return CheckboxListTile(
                title: Text(condition),
                value: _selectedHealthConditions.contains(condition),
                onChanged: (bool? value) {
                  setState(() {
                    if (value == true) {
                      if (condition == 'None') {
                        _selectedHealthConditions = ['None'];
                      } else {
                        _selectedHealthConditions.remove('None');
                        _selectedHealthConditions.add(condition);
                      }
                    } else {
                      _selectedHealthConditions.remove(condition);
                    }
                  });
                },
                controlAffinity: ListTileControlAffinity.leading,
                dense: true,
              );
            }).toList(),
          ),
        ),
      ],
    );
  }

  Widget _buildAllergiesSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Allergies (Select all that apply)',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.grey[700],
            fontSize: 14,
          ),
        ),
        const SizedBox(height: 8),
        Container(
          decoration: BoxDecoration(
            color: Colors.grey[50],
            border: Border.all(color: Colors.grey[300]!, width: 1.5),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            children: _commonAllergies.map((allergy) {
              return CheckboxListTile(
                title: Text(allergy),
                value: _selectedAllergies.contains(allergy),
                onChanged: (bool? value) {
                  setState(() {
                    if (value == true) {
                      if (allergy == 'None') {
                        _selectedAllergies = ['None'];
                      } else {
                        _selectedAllergies.remove('None');
                        _selectedAllergies.add(allergy);
                      }
                    } else {
                      _selectedAllergies.remove(allergy);
                    }
                  });
                },
                controlAffinity: ListTileControlAffinity.leading,
                dense: true,
              );
            }).toList(),
          ),
        ),
      ],
    );
  }

  Widget _buildAdditionalNotesField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Additional Health Notes (Optional)',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.grey[700],
            fontSize: 14,
          ),
        ),
        const SizedBox(height: 8),
        Container(
          decoration: BoxDecoration(
            color: Colors.grey[50],
            border: Border.all(color: Colors.grey[300]!, width: 1.5),
            borderRadius: BorderRadius.circular(12),
          ),
          child: TextField(
            controller: _otherNotesController,
            maxLines: 3,
            decoration: InputDecoration(
              contentPadding: const EdgeInsets.all(16),
              border: InputBorder.none,
              hintText: 'Any other health information or special needs...',
              hintStyle: TextStyle(color: Colors.grey[500]),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildDropdownField(
    String label,
    List<String> options,
    String value,
    ValueChanged<String?> onChanged,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.grey[700],
            fontSize: 14,
          ),
        ),
        const SizedBox(height: 8),
        Container(
          height: 56,
          decoration: BoxDecoration(
            color: Colors.grey[50],
            border: Border.all(color: Colors.grey[300]!, width: 1.5),
            borderRadius: BorderRadius.circular(12),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: value,
              isExpanded: true,
              icon: Padding(
                padding: const EdgeInsets.only(right: 16),
                child: Icon(
                  Icons.arrow_drop_down,
                  color: primaryBlue,
                  size: 28,
                ),
              ),
              items: options.map((String option) {
                return DropdownMenuItem<String>(
                  value: option,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Text(option, style: const TextStyle(fontSize: 16)),
                  ),
                );
              }).toList(),
              onChanged: onChanged,
            ),
          ),
        ),
      ],
    );
  }

  Future<void> _selectDate() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now().subtract(
        const Duration(days: 365 * 3),
      ), // Default to 3 years ago
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
    );

    if (picked != null && picked != _selectedDate) {
      setState(() {
        _selectedDate = picked;
      });
    }
  }

  Future<void> _registerChild() async {
    // Validation
    if (_childNameController.text.isEmpty) {
      setState(() => _errorMessage = 'Please enter child\'s name');
      return;
    }

    if (_selectedDate == null) {
      setState(() => _errorMessage = 'Please select date of birth');
      return;
    }

    if (_guardianNameController.text.isEmpty) {
      setState(() => _errorMessage = 'Please enter guardian\'s name');
      return;
    }

    if (_contactNumberController.text.isEmpty) {
      setState(() => _errorMessage = 'Please enter contact number');
      return;
    }

    // Validate contact number format
    if (_contactNumberController.text.length < 10) {
      setState(() => _errorMessage = 'Please enter a valid contact number');
      return;
    }

    // Validate birth measurements if provided
    if (_birthWeightController.text.isNotEmpty) {
      double? weight = double.tryParse(_birthWeightController.text);
      if (weight == null || weight <= 0 || weight > 10) {
        setState(
          () => _errorMessage = 'Please enter a valid birth weight (0.1-10 kg)',
        );
        return;
      }
    }

    if (_birthLengthController.text.isNotEmpty) {
      int? length = int.tryParse(_birthLengthController.text);
      if (length == null || length <= 0 || length > 100) {
        setState(
          () => _errorMessage = 'Please enter a valid birth length (1-100 cm)',
        );
        return;
      }
    }

    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    // Simulate registration process
    await Future.delayed(const Duration(seconds: 2));

    // Return child data to home page
    final childData = {
      'name': _childNameController.text.trim(),
      'dateOfBirth': _selectedDate!,
      'gender': _childGender,
      'guardianName': _guardianNameController.text.trim(),
      'contactNumber': _contactNumberController.text.trim(),
      'birthWeight': _birthWeightController.text.isNotEmpty
          ? double.parse(_birthWeightController.text)
          : null,
      'birthLength': _birthLengthController.text.isNotEmpty
          ? int.parse(_birthLengthController.text)
          : null,
      'healthConditions': _selectedHealthConditions,
      'allergies': _selectedAllergies,
      'additionalNotes': _otherNotesController.text.trim(),
    };

    Navigator.pop(context, childData);

    setState(() => _isLoading = false);
  }

  // Calculate age from date of birth - Improved version
  String _calculateAge(DateTime dob) {
    final now = DateTime.now();
    int years = now.year - dob.year;
    int months = now.month - dob.month;
    int days = now.day - dob.day;

    if (days < 0) {
      months--;
      // Get the number of days in the previous month
      final previousMonth = DateTime(now.year, now.month - 1, dob.day);
      days = now.difference(previousMonth).inDays + 1;
    }

    if (months < 0) {
      years--;
      months += 12;
    }

    if (years > 0) {
      if (months > 0) {
        return '$years year${years > 1 ? 's' : ''} $months month${months > 1 ? 's' : ''}';
      } else {
        return '$years year${years > 1 ? 's' : ''}';
      }
    } else if (months > 0) {
      return '$months month${months > 1 ? 's' : ''}';
    } else {
      return '$days day${days > 1 ? 's' : ''}';
    }
  }

  @override
  void dispose() {
    _childNameController.dispose();
    _guardianNameController.dispose();
    _contactNumberController.dispose();
    _birthWeightController.dispose();
    _birthLengthController.dispose();
    _otherNotesController.dispose();
    super.dispose();
  }
}

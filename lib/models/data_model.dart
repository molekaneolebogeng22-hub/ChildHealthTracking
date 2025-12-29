class Child {
  final String id;
  final String name;
  final DateTime dateOfBirth;
  final double? birthWeight; // Made nullable
  final double? birthHeight; // Made nullable
  final String gender;
  final String guardianName;
  final String contact;
  final List<GrowthRecord> growthRecords;

  Child({
    required this.id,
    required this.name,
    required this.dateOfBirth,
    this.birthWeight, // Now optional
    this.birthHeight, // Now optional
    required this.gender,
    required this.guardianName,
    required this.contact,
    List<GrowthRecord>? growthRecords,
  }) : growthRecords = growthRecords ?? [];

  // Method to get current age in months
  String get currentAge {
    final now = DateTime.now();
    final difference = now.difference(dateOfBirth);
    final months = difference.inDays ~/ 30;
    return '$months months';
  }

  // Method to get all growth records including birth data
  List<GrowthRecord> getAllGrowthRecords() {
    final allRecords = <GrowthRecord>[];

    // Only create birth record if we have birth measurements
    if (birthWeight != null && birthHeight != null) {
      final birthRecord = GrowthRecord(
        date: dateOfBirth,
        weight: birthWeight!,
        height: birthHeight!,
        headCircumference: null,
        type: 'Birth',
        notes: 'Birth measurements',
      );
      allRecords.add(birthRecord);
    }

    // Add other growth records
    allRecords.addAll(growthRecords);

    // Sort by date (oldest first)
    allRecords.sort((a, b) => a.date.compareTo(b.date));
    return allRecords;
  }

  // Factory constructor to create Child from Map
  factory Child.fromMap(Map<String, dynamic> map) {
    print('Creating Child from map: $map'); // Debug print

    return Child(
      id:
          map['id']?.toString() ??
          DateTime.now().millisecondsSinceEpoch.toString(),
      name: map['name']?.toString() ?? 'Unknown',
      dateOfBirth: _parseDate(map['dateOfBirth']),
      birthWeight: _parseDouble(map['birthWeight']),
      birthHeight:
          _parseDouble(map['birthLength']) ??
          _parseDouble(map['birthHeight']), // Try both field names
      gender: map['gender']?.toString() ?? 'Unknown',
      guardianName: map['guardianName']?.toString() ?? 'Unknown',
      contact:
          map['contactNumber']?.toString() ??
          map['contact']?.toString() ??
          'Unknown',
      growthRecords: _parseGrowthRecords(map['growthRecords']),
    );
  }

  // Helper method to safely parse double values
  static double? _parseDouble(dynamic value) {
    if (value == null) return null;
    if (value is double) return value;
    if (value is int) return value.toDouble();
    if (value is String) {
      try {
        return double.parse(value);
      } catch (e) {
        print('Error parsing double from string: $value');
        return null;
      }
    }
    return null;
  }

  // Helper method to parse growth records
  static List<GrowthRecord> _parseGrowthRecords(dynamic recordsData) {
    if (recordsData is List) {
      return recordsData
          .whereType<Map<String, dynamic>>()
          .map((recordMap) {
            try {
              return GrowthRecord.fromMap(recordMap);
            } catch (e) {
              print('Error parsing growth record: $e');
              return null;
            }
          })
          .whereType<GrowthRecord>() // Filter out nulls
          .toList();
    }
    return [];
  }

  // Helper method to parse date
  static DateTime _parseDate(dynamic dateData) {
    if (dateData == null) return DateTime.now();

    if (dateData is DateTime) return dateData;

    if (dateData is String) {
      // Handle "23/10/2024" format
      if (dateData.contains('/')) {
        try {
          final parts = dateData.split('/');
          if (parts.length == 3) {
            final day = int.parse(parts[0]);
            final month = int.parse(parts[1]);
            final year = int.parse(parts[2]);
            return DateTime(year, month, day);
          }
        } catch (e) {
          print('Error parsing date from slash format: $e');
        }
      }
      // Try standard DateTime parse
      try {
        return DateTime.parse(dateData);
      } catch (e) {
        print('Error parsing date: $e');
      }
    }

    return DateTime.now();
  }

  // Convert to map for storage
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'dateOfBirth': dateOfBirth.millisecondsSinceEpoch,
      'birthWeight': birthWeight,
      'birthHeight': birthHeight,
      'gender': gender,
      'guardianName': guardianName,
      'contact': contact,
      'growthRecords': growthRecords.map((record) => record.toMap()).toList(),
    };
  }

  // Method to add new growth measurement
  Child copyWithNewMeasurement(GrowthRecord newMeasurement) {
    final updatedHistory = List<GrowthRecord>.from(growthRecords)
      ..add(newMeasurement);

    return Child(
      id: id,
      name: name,
      dateOfBirth: dateOfBirth,
      birthWeight: birthWeight,
      birthHeight: birthHeight,
      gender: gender,
      guardianName: guardianName,
      contact: contact,
      growthRecords: updatedHistory,
    );
  }

  // Method to get precise age for calculations
  double get preciseAgeInMonths {
    final now = DateTime.now();
    final difference = now.difference(dateOfBirth);
    return difference.inDays / 30.44; // Average days per month
  }
}

class GrowthRecord {
  final DateTime date;
  final double weight;
  final double height;
  final double? headCircumference;
  final String type;
  final String? notes;

  GrowthRecord({
    required this.date,
    required this.weight,
    required this.height,
    this.headCircumference,
    required this.type,
    this.notes,
  });

  // Calculate BMI
  double get bmi {
    final heightInMeters = height / 100;
    return weight / (heightInMeters * heightInMeters);
  }

  // Factory constructor to create GrowthRecord from Map
  factory GrowthRecord.fromMap(Map<String, dynamic> map) {
    return GrowthRecord(
      date: DateTime.fromMillisecondsSinceEpoch(map['date']),
      weight: (map['weight'] as num).toDouble(),
      height: (map['height'] as num).toDouble(),
      headCircumference: map['headCircumference'] != null
          ? (map['headCircumference'] as num).toDouble()
          : null,
      type: map['type'] ?? '',
      notes: map['notes'],
    );
  }

  // Convert to map for storage
  Map<String, dynamic> toMap() {
    return {
      'date': date.millisecondsSinceEpoch,
      'weight': weight,
      'height': height,
      'headCircumference': headCircumference,
      'type': type,
      'notes': notes,
    };
  }

  // Copy with method for updates
  GrowthRecord copyWith({
    DateTime? date,
    double? weight,
    double? height,
    double? headCircumference,
    String? type,
    String? notes,
  }) {
    return GrowthRecord(
      date: date ?? this.date,
      weight: weight ?? this.weight,
      height: height ?? this.height,
      headCircumference: headCircumference ?? this.headCircumference,
      type: type ?? this.type,
      notes: notes ?? this.notes,
    );
  }
}

// Growth Standards Data
class GrowthStandards {
  static Map<String, List<Map<String, dynamic>>> get weightForAge {
    return {
      'boys': [
        {'age': 0, 'p3': 2.5, 'p50': 3.3, 'p97': 4.5},
        {'age': 3, 'p3': 4.5, 'p50': 6.0, 'p97': 7.5},
        {'age': 6, 'p3': 6.5, 'p50': 7.5, 'p97': 9.0},
        {'age': 9, 'p3': 7.5, 'p50': 8.5, 'p97': 10.0},
        {'age': 12, 'p3': 8.0, 'p50': 9.5, 'p97': 11.5},
        {'age': 18, 'p3': 9.0, 'p50': 10.5, 'p97': 12.5},
        {'age': 24, 'p3': 10.0, 'p50': 12.0, 'p97': 14.5},
      ],
      'girls': [
        {'age': 0, 'p3': 2.4, 'p50': 3.2, 'p97': 4.2},
        {'age': 3, 'p3': 4.0, 'p50': 5.5, 'p97': 7.0},
        {'age': 6, 'p3': 6.0, 'p50': 7.0, 'p97': 8.5},
        {'age': 9, 'p3': 7.0, 'p50': 8.0, 'p97': 9.5},
        {'age': 12, 'p3': 7.5, 'p50': 8.5, 'p97': 10.5},
        {'age': 18, 'p3': 8.5, 'p50': 9.5, 'p97': 11.5},
        {'age': 24, 'p3': 9.5, 'p50': 11.0, 'p97': 13.5},
      ],
    };
  }

  static Map<String, List<Map<String, dynamic>>> get heightForAge {
    return {
      'boys': [
        {'age': 0, 'p3': 45, 'p50': 50, 'p97': 55},
        {'age': 3, 'p3': 57, 'p50': 61, 'p97': 65},
        {'age': 6, 'p3': 63, 'p50': 67, 'p97': 71},
        {'age': 9, 'p3': 68, 'p50': 72, 'p97': 76},
        {'age': 12, 'p3': 71, 'p50': 76, 'p97': 80},
        {'age': 18, 'p3': 76, 'p50': 81, 'p97': 86},
        {'age': 24, 'p3': 82, 'p50': 87, 'p97': 92},
      ],
      'girls': [
        {'age': 0, 'p3': 44, 'p50': 49, 'p97': 54},
        {'age': 3, 'p3': 55, 'p50': 59, 'p97': 63},
        {'age': 6, 'p3': 61, 'p50': 65, 'p97': 69},
        {'age': 9, 'p3': 66, 'p50': 70, 'p97': 74},
        {'age': 12, 'p3': 69, 'p50': 74, 'p97': 78},
        {'age': 18, 'p3': 74, 'p50': 79, 'p97': 84},
        {'age': 24, 'p3': 80, 'p50': 85, 'p97': 90},
      ],
    };
  }

  static Map<String, List<Map<String, dynamic>>> get headCircumferenceForAge {
    return {
      'boys': [
        {'age': 0, 'p3': 33, 'p50': 35, 'p97': 37},
        {'age': 3, 'p3': 38, 'p50': 40, 'p97': 42},
        {'age': 6, 'p3': 41, 'p50': 43, 'p97': 45},
        {'age': 9, 'p3': 43, 'p50': 45, 'p97': 47},
        {'age': 12, 'p3': 44, 'p50': 46, 'p97': 48},
        {'age': 18, 'p3': 45, 'p50': 47, 'p97': 49},
        {'age': 24, 'p3': 46, 'p50': 48, 'p97': 50},
      ],
      'girls': [
        {'age': 0, 'p3': 32, 'p50': 34, 'p97': 36},
        {'age': 3, 'p3': 37, 'p50': 39, 'p97': 41},
        {'age': 6, 'p3': 40, 'p50': 42, 'p97': 44},
        {'age': 9, 'p3': 42, 'p50': 44, 'p97': 46},
        {'age': 12, 'p3': 43, 'p50': 45, 'p97': 47},
        {'age': 18, 'p3': 44, 'p50': 46, 'p97': 48},
        {'age': 24, 'p3': 45, 'p50': 47, 'p97': 49},
      ],
    };
  }
}

// Immunization related classes
class Vaccine {
  final String id;
  final String name;
  final String description;
  final int recommendedAge; // in months
  final List<String> doses;
  final String category;

  Vaccine({
    required this.id,
    required this.name,
    required this.description,
    required this.recommendedAge,
    required this.doses,
    required this.category,
  });

  factory Vaccine.fromMap(Map<String, dynamic> map) {
    return Vaccine(
      id: map['id'] ?? '',
      name: map['name'] ?? '',
      description: map['description'] ?? '',
      recommendedAge: map['recommendedAge'] ?? 0,
      doses: List<String>.from(map['doses'] ?? []),
      category: map['category'] ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'recommendedAge': recommendedAge,
      'doses': doses,
      'category': category,
    };
  }
}

class ImmunizationRecord {
  final String vaccineId;
  final DateTime dateGiven;
  final String dose;
  final String? batchNumber;
  final String? administeredBy;
  final String? notes;

  ImmunizationRecord({
    required this.vaccineId,
    required this.dateGiven,
    required this.dose,
    this.batchNumber,
    this.administeredBy,
    this.notes,
  });

  factory ImmunizationRecord.fromMap(Map<String, dynamic> map) {
    return ImmunizationRecord(
      vaccineId: map['vaccineId'] ?? '',
      dateGiven: DateTime.fromMillisecondsSinceEpoch(map['dateGiven']),
      dose: map['dose'] ?? '',
      batchNumber: map['batchNumber'],
      administeredBy: map['administeredBy'],
      notes: map['notes'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'vaccineId': vaccineId,
      'dateGiven': dateGiven.millisecondsSinceEpoch,
      'dose': dose,
      'batchNumber': batchNumber,
      'administeredBy': administeredBy,
      'notes': notes,
    };
  }
}

// Medical History classes
class MedicalCondition {
  final String id;
  final String name;
  final DateTime diagnosisDate;
  final String? severity;
  final String? treatment;
  final String? notes;

  MedicalCondition({
    required this.id,
    required this.name,
    required this.diagnosisDate,
    this.severity,
    this.treatment,
    this.notes,
  });

  factory MedicalCondition.fromMap(Map<String, dynamic> map) {
    return MedicalCondition(
      id: map['id'] ?? '',
      name: map['name'] ?? '',
      diagnosisDate: DateTime.fromMillisecondsSinceEpoch(map['diagnosisDate']),
      severity: map['severity'],
      treatment: map['treatment'],
      notes: map['notes'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'diagnosisDate': diagnosisDate.millisecondsSinceEpoch,
      'severity': severity,
      'treatment': treatment,
      'notes': notes,
    };
  }
}

class Allergy {
  final String id;
  final String allergen;
  final String reaction;
  final String severity;
  final String? treatment;
  final DateTime? firstObserved;

  Allergy({
    required this.id,
    required this.allergen,
    required this.reaction,
    required this.severity,
    this.treatment,
    this.firstObserved,
  });

  factory Allergy.fromMap(Map<String, dynamic> map) {
    return Allergy(
      id: map['id'] ?? '',
      allergen: map['allergen'] ?? '',
      reaction: map['reaction'] ?? '',
      severity: map['severity'] ?? '',
      treatment: map['treatment'],
      firstObserved: map['firstObserved'] != null
          ? DateTime.fromMillisecondsSinceEpoch(map['firstObserved'])
          : null,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'allergen': allergen,
      'reaction': reaction,
      'severity': severity,
      'treatment': treatment,
      'firstObserved': firstObserved?.millisecondsSinceEpoch,
    };
  }
}

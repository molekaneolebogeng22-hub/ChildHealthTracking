import 'package:flutter/foundation.dart';

class Appointment {
  final String id;
  final String childId;
  final String title;
  final String description;
  final DateTime date;
  final String status;

  Appointment({
    required this.id,
    required this.childId,
    required this.title,
    required this.description,
    required this.date,
    required this.status,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'childId': childId,
      'title': title,
      'description': description,
      'date': date.toIso8601String(),
      'status': status,
    };
  }

  factory Appointment.fromMap(Map<String, dynamic> map) {
    return Appointment(
      id: map['id'] ?? '',
      childId: map['childId'] ?? '',
      title: map['title'] ?? '',
      description: map['description'] ?? '',
      date: DateTime.parse(map['date']),
      status: map['status'] ?? '',
    );
  }
}

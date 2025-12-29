import 'package:flutter/material.dart';
import '../models/appointment_model.dart';
import '../models/data_model.dart'; // for Child model
import 'package:flutter/foundation.dart';

class AppointmentTrackingScreen extends StatefulWidget {
  final Map<String, dynamic> childData;
  const AppointmentTrackingScreen({super.key, required this.childData});

  @override
  State<AppointmentTrackingScreen> createState() =>
      _AppointmentTrackingScreenState();
}

class _AppointmentTrackingScreenState extends State<AppointmentTrackingScreen> {
  final List<Appointment> _appointments = [];

  // Add new appointment
  void _addAppointment() async {
    final newAppointment = await showDialog<Appointment>(
      context: context,
      builder: (context) => const _AddAppointmentDialog(),
    );

    if (newAppointment != null) {
      setState(() => _appointments.add(newAppointment));
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Appointment added successfully!')),
      );
    }
  }

  // Update appointment status
  void _updateStatus(Appointment appointment, String newStatus) {
    setState(() {
      final index = _appointments.indexWhere((a) => a.id == appointment.id);
      if (index != -1) {
        _appointments[index] = Appointment(
          id: appointment.id,
          childId: appointment.childId,
          title: appointment.title,
          description: appointment.description,
          date: appointment.date, // fixed name
          status: newStatus,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Appointment Tracking')),
      body: _appointments.isEmpty
          ? const Center(child: Text('No appointments yet.'))
          : ListView.builder(
              itemCount: _appointments.length,
              itemBuilder: (context, index) {
                final appointment = _appointments[index];
                return Card(
                  margin: const EdgeInsets.all(8),
                  child: ListTile(
                    title: Text(appointment.title),
                    subtitle: Text(
                      '${appointment.description}\nDate: ${appointment.date}',
                    ),
                    trailing: PopupMenuButton<String>(
                      onSelected: (value) => _updateStatus(appointment, value),
                      itemBuilder: (context) => [
                        const PopupMenuItem(
                          value: 'completed',
                          child: Text('Mark Completed'),
                        ),
                        const PopupMenuItem(
                          value: 'cancelled',
                          child: Text('Cancel'),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: _addAppointment,
        child: const Icon(Icons.add),
      ),
    );
  }
}

// Add Appointment Dialog
class _AddAppointmentDialog extends StatefulWidget {
  const _AddAppointmentDialog();

  @override
  State<_AddAppointmentDialog> createState() => _AddAppointmentDialogState();
}

class _AddAppointmentDialogState extends State<_AddAppointmentDialog> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();
  DateTime? _selectedDate;

  void _pickDate() async {
    final date = await showDatePicker(
      context: context,
      firstDate: DateTime.now(),
      lastDate: DateTime(2100),
      initialDate: DateTime.now(),
    );

    if (date != null) {
      final time = await showTimePicker(
        context: context,
        initialTime: TimeOfDay.now(),
      );

      if (time != null) {
        setState(() {
          _selectedDate = DateTime(
            date.year,
            date.month,
            date.day,
            time.hour,
            time.minute,
          );
        });
      }
    }
  }

  void _submit() {
    if (_formKey.currentState!.validate() && _selectedDate != null) {
      final appointment = Appointment(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        childId: 'child-001', // link dynamically if needed
        title: _titleController.text.trim(),
        description: _descriptionController.text.trim(),
        date: _selectedDate!, // ✅ fixed name
        status: 'pending',
      );
      Navigator.pop(context, appointment);
    }
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Add Appointment'),
      content: Form(
        key: _formKey,
        child: SingleChildScrollView(
          child: Column(
            children: [
              TextFormField(
                controller: _titleController,
                decoration: const InputDecoration(labelText: 'Title'),
                validator: (value) => value!.isEmpty ? 'Enter a title' : null,
              ),
              TextFormField(
                controller: _descriptionController,
                decoration: const InputDecoration(labelText: 'Description'),
                validator: (value) =>
                    value!.isEmpty ? 'Enter a description' : null,
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      _selectedDate == null
                          ? 'No date selected'
                          : 'Date: ${_selectedDate.toString()}',
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.calendar_today),
                    onPressed: _pickDate,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        ElevatedButton(onPressed: _submit, child: const Text('Save')),
      ],
    );
  }
}

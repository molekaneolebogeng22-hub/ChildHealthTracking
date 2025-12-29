// TODO Implement this library.
// First, let's create the missing screens in your screens folder:

// screens/educational_guides_screen.dart
import 'package:flutter/material.dart';

class GrowthStandardsScreen extends StatelessWidget {
  const GrowthStandardsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Growth Standards Guide')),
      body: const Center(child: Text('Growth Standards Guide Content')),
    );
  }
}

class CheckupsScheduleScreen extends StatelessWidget {
  const CheckupsScheduleScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Checkups Schedule Guide')),
      body: const Center(child: Text('Checkups Schedule Guide Content')),
    );
  }
}

class RecordsKeepingScreen extends StatelessWidget {
  const RecordsKeepingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Records Keeping Guide')),
      body: const Center(child: Text('Records Keeping Guide Content')),
    );
  }
}

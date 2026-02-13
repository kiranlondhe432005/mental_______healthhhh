import 'package:flutter/material.dart';
import 'AppointmentScreen.dart';

class AllRecordsScreen extends StatelessWidget {
  final String patientName;
  final String recordType;
  final DateTime recordDate;

  const AllRecordsScreen({
    super.key,
    required this.patientName,
    required this.recordType,
    required this.recordDate,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("All Records")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Card(
              child: ListTile(
                title: Text("Patient: $patientName"),
                subtitle: Text("Type: $recordType"),
                trailing: Text(
                  "${recordDate.day}/${recordDate.month}/${recordDate.year}",
                ),
              ),
            ),

            const SizedBox(height: 40),

            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => AppointmentScreen(
                      patientName: patientName,
                      recordType: recordType,
                    ),
                  ),
                );
              },
              child: const Text("Book Appointment"),
            ),
          ],
        ),
      ),
    );
  }
}

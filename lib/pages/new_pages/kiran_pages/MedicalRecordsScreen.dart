import 'package:flutter/material.dart';
import 'AddRecordScreen.dart';

class MedicalRecordsScreen extends StatelessWidget {
  const MedicalRecordsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        title: const Text("Medical Records"),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const SizedBox(height: 40),

            /// IMAGE
            Container(
              height: 150,
              width: 150,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.grey.shade300,
              ),
              child: const Icon(
                Icons.medical_services,
                size: 80,
                color: Colors.teal,
              ),
            ),

            const SizedBox(height: 30),

            /// TITLE
            const Text(
              "Add a medical record.",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 10),

            /// SUBTITLE
            const Text(
              "A detailed health history helps a doctor diagnose you better.",
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.grey),
            ),

            const SizedBox(height: 30),

            /// ADD RECORD BUTTON
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const AddRecordScreen(
                        patientName: "",
                        recordType: "",
                        recordDate: null,
                      ),
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.grey.shade400,
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
                child: const Text("Add a record"),
              ),
            ),

            const SizedBox(height: 30),

            const Divider(),

            const SizedBox(height: 20),

            /// BOTTOM OPTIONS
            optionRow(Icons.camera_alt, "Take a photo"),
            const SizedBox(height: 15),
            optionRow(Icons.photo, "Upload from gallery"),
            const SizedBox(height: 15),
            optionRow(Icons.insert_drive_file, "Upload files"),
          ],
        ),
      ),
    );
  }

  Widget optionRow(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, color: Colors.blueGrey),
        const SizedBox(width: 10),
        Text(text, style: const TextStyle(fontSize: 16)),
      ],
    );
  }
}

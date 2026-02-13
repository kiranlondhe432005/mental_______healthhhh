import 'package:flutter/material.dart';
import 'alldoc.dart';

class SelectPackageScreen extends StatefulWidget {
  final String patientName;
  final String recordType;
  final DateTime selectedDate;
  final String selectedTime;
  final int selectedReminder;

  const SelectPackageScreen({
    super.key,
    required this.patientName,
    required this.recordType,
    required this.selectedDate,
    required this.selectedTime,
    required this.selectedReminder,
  });

  @override
  State<SelectPackageScreen> createState() => _SelectPackageScreenState();
}

class _SelectPackageScreenState extends State<SelectPackageScreen> {
  int? selectedDuration;
  String? selectedPackage;

  final List<int> durations = [30, 60, 90, 120, 150];

  Widget packageCard(
    String title,
    String subtitle,
    String price,
    IconData icon,
  ) {
    final bool isSelected = selectedPackage == title;

    return GestureDetector(
      onTap: () {
        setState(() {
          selectedPackage = title;
        });
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 16),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          border: Border.all(
            color: isSelected ? Colors.black : Colors.grey.shade400,
          ),
          borderRadius: BorderRadius.circular(20),
          color: Colors.white,
        ),
        child: Row(
          children: [
            Icon(icon, size: 30),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(subtitle),
                ],
              ),
            ),
            Text(
              price,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Select package")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Select Duration",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            DropdownButtonFormField<int>(
              value: selectedDuration,
              hint: const Text("Select"),
              items: durations
                  .map(
                    (e) =>
                        DropdownMenuItem(value: e, child: Text("$e Minutes")),
                  )
                  .toList(),
              onChanged: (value) {
                setState(() {
                  selectedDuration = value;
                });
              },
              decoration: const InputDecoration(border: OutlineInputBorder()),
            ),
            const SizedBox(height: 30),
            const Text(
              "Select Package",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            packageCard(
              "Messaging",
              "Chat through text messages",
              "₹700",
              Icons.chat_bubble_outline,
            ),
            packageCard(
              "Voice call",
              "Speak via audio call",
              "₹1,200",
              Icons.call,
            ),
            packageCard(
              "Video call",
              "Chat face to face",
              "₹1,800",
              Icons.videocam,
            ),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: (selectedDuration == null || selectedPackage == null)
                    ? null
                    : () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => AllDocScreen(
                              patientName: widget.patientName,
                              recordType: widget.recordType,
                              selectedDate: widget.selectedDate,
                              selectedTime: widget.selectedTime,
                              selectedReminder: widget.selectedReminder,
                              duration: selectedDuration!,
                              packageType: selectedPackage!,
                            ),
                          ),
                        );
                      },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.black,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
                child: const Text(
                  "Continue",
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

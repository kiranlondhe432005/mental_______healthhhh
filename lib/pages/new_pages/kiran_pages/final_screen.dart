import 'package:flutter/material.dart';
import '../../main_screens/home_page_screen.dart';

class FinalScreen extends StatelessWidget {
  final String patientName;
  final String recordType;
  final DateTime selectedDate;
  final String selectedTime;
  final int selectedReminder;
  final int duration;
  final String packageType;
  final String doctorName;
  final String doctorFee;
  final String bookingMode;

  const FinalScreen({
    super.key,
    required this.patientName,
    required this.recordType,
    required this.selectedDate,
    required this.selectedTime,
    required this.selectedReminder,
    required this.duration,
    required this.packageType,
    required this.doctorName,
    required this.doctorFee,
    required this.bookingMode,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        title: const Text("Appointment Confirmed"),
        automaticallyImplyLeading: false,
        actions: [
          IconButton(
            icon: const Icon(Icons.home),
            onPressed: () {
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (_) => const HomeScreen()),
                (route) => false,
              );
            },
          ),
        ],
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            /// SUCCESS ICON
            const Icon(Icons.check_circle, color: Colors.green, size: 100),

            const SizedBox(height: 20),

            const Text(
              "Congratulations 🎉",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 10),

            const Text(
              "Your appointment is successfully booked!",
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 16),
            ),

            const SizedBox(height: 30),

            /// BOOKING DETAILS CARD
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Booking Details",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),

                  const SizedBox(height: 15),

                  detailRow("Patient", patientName),
                  detailRow("Record Type", recordType),
                  detailRow("Doctor", doctorName),
                  detailRow("Mode", bookingMode),
                  detailRow("Package", packageType),
                  detailRow("Duration", "$duration Minutes"),
                  detailRow(
                    "Date",
                    "${selectedDate.day}/${selectedDate.month}/${selectedDate.year}",
                  ),
                  detailRow("Time", selectedTime),
                  detailRow("Reminder", "$selectedReminder Minutes Before"),

                  const Divider(height: 30),

                  /// PAYMENT SECTION
                  const Text(
                    "Payment Summary",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),

                  const SizedBox(height: 15),

                  detailRow("Consultation Fee", doctorFee),
                  detailRow("Platform Charges", "₹50"),
                  detailRow("GST", "₹18"),

                  const Divider(height: 30),

                  detailRow(
                    "Total Paid",
                    calculateTotal(doctorFee),
                    isBold: true,
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),

            /// DONE BUTTON
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.popUntil(context, (route) => route.isFirst);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.black,
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
                child: const Text("Done"),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget detailRow(String title, String value, {bool isBold = false}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title),
          Text(
            value,
            style: TextStyle(
              fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
            ),
          ),
        ],
      ),
    );
  }

  String calculateTotal(String fee) {
    int consultation = int.parse(fee.replaceAll("₹", ""));
    int total = consultation + 50 + 18;
    return "₹$total";
  }
}

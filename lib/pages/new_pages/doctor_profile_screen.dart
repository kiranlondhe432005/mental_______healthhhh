import 'package:flutter/material.dart';
import 'final_screen.dart';

class DoctorProfileScreen extends StatefulWidget {
  final String patientName;
  final String recordType;
  final DateTime selectedDate;
  final String selectedTime;
  final int selectedReminder;
  final int duration;
  final String packageType;
  final String doctorName;
  final String doctorFee;

  const DoctorProfileScreen({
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
  });

  @override
  State<DoctorProfileScreen> createState() => _DoctorProfileScreenState();
}

class _DoctorProfileScreenState extends State<DoctorProfileScreen> {
  String selectedMode = "In-Person";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          "Doctor Profile",
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          children: [
            const SizedBox(height: 10),
            // PROFILE IMAGE & HEADER
            Center(
              child: Column(
                children: [
                  const CircleAvatar(
                    radius: 60,
                    backgroundImage: NetworkImage(
                      'https://via.placeholder.com/150',
                    ), // Replace with actual asset
                  ),
                  const SizedBox(height: 15),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        widget.doctorName,
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(width: 5),
                      const Icon(Icons.verified, color: Colors.green, size: 20),
                    ],
                  ),
                  const Text(
                    "Mental Health Counsellor",
                    style: TextStyle(color: Colors.grey, fontSize: 16),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    "${widget.doctorFee} Therapist Fee",
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // REPORT & SHARE BUTTONS
            Row(
              children: [
                Expanded(child: actionButton(Icons.priority_high, "Report")),
                const SizedBox(width: 15),
                Expanded(child: actionButton(Icons.share_outlined, "Share")),
              ],
            ),

            const SizedBox(height: 20),

            // BOOK APPOINTMENT BUTTON
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => FinalScreen(
                        patientName: widget.patientName,
                        recordType: widget.recordType,
                        selectedDate: widget.selectedDate,
                        selectedTime: widget.selectedTime,
                        selectedReminder: widget.selectedReminder,
                        duration: widget.duration,
                        packageType: widget.packageType,
                        doctorName: widget.doctorName,
                        doctorFee: widget.doctorFee,
                        bookingMode: selectedMode,
                      ),
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF2C2C2E),
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
                child: const Text(
                  "Book Appointment",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 25),

            // INFO CARD (Credentials, Experience, etc.)
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(25),
                border: Border.all(color: Colors.black, width: 1),
              ),
              child: Column(
                children: [
                  infoRow(
                    Icons.school_outlined,
                    "Postgraduate Diploma in Rehabilitation Psychologist",
                  ),
                  const Divider(height: 25),
                  Row(
                    children: [
                      Expanded(
                        child: infoRow(
                          Icons.work_outline,
                          "1 year of experience",
                        ),
                      ),
                      Expanded(
                        child: infoRow(Icons.location_on_outlined, "Jaipur"),
                      ),
                    ],
                  ),
                  const Divider(height: 25),
                  Row(
                    children: [
                      Expanded(
                        child: infoRow(
                          Icons.chat_bubble_outline,
                          "Hindi, English",
                        ),
                      ),
                      Expanded(child: infoRow(Icons.person_outline, "Female")),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),

            // SLOT SELECTION SECTION
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(25),
                border: Border.all(color: Colors.black, width: 1),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.calendar_today_outlined, size: 20),
                      const SizedBox(width: 10),
                      const Text(
                        "Select Booking Slots",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  // MODE SELECTOR
                  Row(
                    children: [
                      Expanded(
                        child: modeSelector("In-Person", Icons.home_outlined),
                      ),
                      const SizedBox(width: 15),
                      Expanded(
                        child: modeSelector("Online", Icons.videocam_outlined),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    "Jaipur",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const Text(
                    "N.K.Towers, Purohit Ji Ka Bagh, Mirza Ismail Road, M.I. Road - 302001",
                    style: TextStyle(color: Colors.grey),
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    "Select Date",
                    style: TextStyle(color: Colors.grey),
                  ),
                  const SizedBox(height: 10),
                  // Placeholder for the horizontal date list
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      DateChip("TUE", "11"),
                      DateChip("WED", "12"),
                      DateChip("THU", "13"),
                      DateChip("FRI", "14"),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget actionButton(IconData icon, String label) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 18),
          const SizedBox(width: 8),
          Text(label, style: const TextStyle(fontWeight: FontWeight.w500)),
        ],
      ),
    );
  }

  Widget infoRow(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, size: 22),
        const SizedBox(width: 10),
        Expanded(child: Text(text, style: const TextStyle(fontSize: 14))),
      ],
    );
  }

  Widget modeSelector(String mode, IconData icon) {
    bool isSelected = selectedMode == mode;
    return GestureDetector(
      onTap: () => setState(() => selectedMode = mode),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFF2C2C2E) : Colors.white,
          borderRadius: BorderRadius.circular(15),
          border: Border.all(
            color: isSelected ? Colors.transparent : Colors.grey.shade300,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              color: isSelected ? Colors.white : Colors.black,
              size: 18,
            ),
            const SizedBox(width: 8),
            Text(
              mode,
              style: TextStyle(
                color: isSelected ? Colors.white : Colors.black,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class DateChip extends StatelessWidget {
  final String day;
  final String date;
  const DateChip(this.day, this.date, {super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.grey.shade200,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        children: [
          Text(
            day,
            style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
          ),
          Text(
            date,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}

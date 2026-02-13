import 'package:flutter/material.dart';
import 'doctor_profile_screen.dart';

class AllDocScreen extends StatefulWidget {
  final String patientName;
  final String recordType;
  final DateTime selectedDate;
  final String selectedTime;
  final int selectedReminder;
  final int duration;
  final String
  packageType; // This will be "Messaging" (700), "Voice call" (1200), or "Video call" (1800)

  const AllDocScreen({
    super.key,
    required this.patientName,
    required this.recordType,
    required this.selectedDate,
    required this.selectedTime,
    required this.selectedReminder,
    required this.duration,
    required this.packageType,
  });

  @override
  State<AllDocScreen> createState() => _AllDocScreenState();
}

class _AllDocScreenState extends State<AllDocScreen> {
  late String activeFilter;

  @override
  void initState() {
    super.initState();
    activeFilter = "Clinical"; // Default top tab filter
  }

  // ---------------- STATIC DATA: 10 Doctors per category ----------------
  final Map<String, List<Map<String, String>>> doctorData = {
    "Messaging": List.generate(
      10,
      (i) => {
        "name": [
          "Mitali Gupta",
          "Sana Khan",
          "Rahul Varma",
          "Anjali Dev",
        ][i % 4],
        "role": "Mental Health Counsellor",
        "fee": "₹700",
        "rating": "4.9",
        "exp": "1 Years",
        "lang": "Hindi, English",
        "via": "Online, In-Person",
      },
    ),
    "Voice call": List.generate(
      10,
      (i) => {
        "name": [
          "Ninad Sharma",
          "Amit Shah",
          "Priya Rai",
          "Vikram Singh",
        ][i % 4],
        "role": "Consultant Psychologist",
        "fee": "₹1200",
        "rating": "4.1",
        "exp": "2 Years",
        "lang": "English, Marathi",
        "via": "Online",
      },
    ),
    "Video call": List.generate(
      10,
      (i) => {
        "name": [
          "Dr. Aryan",
          "Dr. Shalini",
          "Dr. K.P. Singh",
          "Dr. Mehta",
        ][i % 4],
        "role": "Senior Psychiatrist",
        "fee": "₹1800",
        "rating": "5.0",
        "exp": "5 Years",
        "lang": "Hindi, English, Punjabi",
        "via": "In-Person",
      },
    ),
  };

  @override
  Widget build(BuildContext context) {
    // Determine which list to show based on the package selected in the previous screen
    final List<Map<String, String>> doctors =
        doctorData[widget.packageType] ?? [];

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          "Find My Therapist",
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
      ),
      body: Column(
        children: [
          /// TOP FILTER CHIPS (As per screenshot)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            child: Row(
              children: [
                filterChip(Icons.tune, "Filters", false),
                const SizedBox(width: 8),
                filterChip(null, "Clinical", activeFilter == "Clinical"),
                const SizedBox(width: 8),
                filterChip(
                  null,
                  "Psychiatrist",
                  activeFilter == "Psychiatrist",
                ),
              ],
            ),
          ),

          /// DOCTOR LIST
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: doctors.length,
              itemBuilder: (context, index) {
                final doc = doctors[index];
                return doctorCard(doc);
              },
            ),
          ),
        ],
      ),

      /// BOTTOM NAVIGATION BAR (Visual only)
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.black,
        unselectedItemColor: Colors.grey,
        currentIndex: 1,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            label: "Home",
          ),
          BottomNavigationBarItem(icon: Icon(Icons.explore), label: "Explore"),
          BottomNavigationBarItem(
            icon: Icon(Icons.add_circle, size: 40),
            label: "",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.medical_services_outlined),
            label: "Doctor",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.chat_outlined),
            label: "Chat",
          ),
        ],
      ),
    );
  }

  Widget filterChip(IconData? icon, String label, bool isSelected) {
    return GestureDetector(
      onTap: () => setState(() => activeFilter = label),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          color: isSelected ? Colors.black : Colors.white,
          borderRadius: BorderRadius.circular(30),
          border: Border.all(color: Colors.grey.shade200),
        ),
        child: Row(
          children: [
            if (icon != null)
              Icon(
                icon,
                size: 18,
                color: isSelected ? Colors.white : Colors.black,
              ),
            if (icon != null) const SizedBox(width: 5),
            Text(
              label,
              style: TextStyle(
                color: isSelected ? Colors.white : Colors.grey.shade700,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget doctorCard(Map<String, String> doc) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(25),
        border: Border.all(color: Colors.grey.shade100),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.05),
            blurRadius: 10,
            spreadRadius: 2,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const CircleAvatar(
                radius: 45,
                backgroundImage: NetworkImage(
                  'https://via.placeholder.com/150',
                ), // Replace with actual asset
              ),
              const SizedBox(width: 15),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            const Icon(
                              Icons.star,
                              color: Colors.amber,
                              size: 18,
                            ),
                            Text(
                              " ${doc['rating']}",
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    Text(
                      doc['name']!,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      doc['role']!,
                      style: const TextStyle(color: Colors.grey),
                    ),
                    const SizedBox(height: 10),
                    Text("Available Via : ${doc['via']}"),
                    Text("Experience : ${doc['exp']}"),
                  ],
                ),
              ),
            ],
          ),
          const Divider(height: 30),
          const Text("Fee per session", style: TextStyle(color: Colors.grey)),
          Text(
            doc['fee']!,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 5),
          const Text("Languages :", style: TextStyle(color: Colors.grey)),
          Text(
            doc['lang']!,
            style: const TextStyle(fontWeight: FontWeight.w500),
          ),
          const SizedBox(height: 15),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => DoctorProfileScreen(
                      patientName: widget.patientName,
                      recordType: widget.recordType,
                      selectedDate: widget.selectedDate,
                      selectedTime: widget.selectedTime,
                      selectedReminder: widget.selectedReminder,
                      duration: widget.duration,
                      packageType: widget.packageType,
                      doctorName: doc['name']!,
                      doctorFee: doc['fee']!,
                    ),
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF2C2C2E),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 15),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
              child: const Text(
                "BOOK NOW",
                style: TextStyle(fontWeight: FontWeight.bold, letterSpacing: 1),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

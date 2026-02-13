import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';
import '../notification_service.dart';
import 'select_package_screen.dart';

class AppointmentScreen extends StatefulWidget {
  final String patientName;
  final String recordType;

  const AppointmentScreen({
    super.key,
    required this.patientName,
    required this.recordType,
  });

  @override
  State<AppointmentScreen> createState() => _AppointmentScreenState();
}

class _AppointmentScreenState extends State<AppointmentScreen> {
  DateTime today = DateTime.now();
  DateTime? selectedDate;

  String? selectedTime;
  int? selectedReminder;

  final List<String> timeSlots = [
    "10:00 AM",
    "12:00 PM",
    "02:00 PM",
    "03:00 PM",
    "04:00 PM",
  ];

  final List<int> reminderOptions = [30, 40, 25, 10, 35];

  @override
  void initState() {
    super.initState();
    selectedDate = today;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Appointment")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: TableCalendar(
                firstDay: today,
                lastDay: DateTime(today.year + 2),
                focusedDay: selectedDate!,
                selectedDayPredicate: (day) => isSameDay(selectedDate, day),
                onDaySelected: (selectedDay, focusedDay) {
                  setState(() {
                    selectedDate = selectedDay;
                  });
                },
              ),
            ),
            const SizedBox(height: 20),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.grey.shade200,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Available Time",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 10,
                    children: timeSlots.map((time) {
                      return ChoiceChip(
                        label: Text(time),
                        selected: selectedTime == time,
                        onSelected: (_) {
                          setState(() {
                            selectedTime = time;
                          });
                        },
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    "Reminder Me Before",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 10,
                    children: reminderOptions.map((min) {
                      return ChoiceChip(
                        label: Text("$min Min"),
                        selected: selectedReminder == min,
                        onSelected: (_) {
                          setState(() {
                            selectedReminder = min;
                          });
                        },
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 30),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () async {
                        if (selectedDate == null ||
                            selectedTime == null ||
                            selectedReminder == null) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text(
                                "Please select date, time and reminder",
                              ),
                            ),
                          );
                          return;
                        }

                        // 🔔 Keep your notification logic
                        await NotificationService.scheduleNotification(
                          scheduledDate: DateTime.now().add(
                            const Duration(seconds: 5),
                          ),
                          title: "Appointment Reminder",
                          body: "You have an upcoming appointment",
                        );

                        // 🔥 Navigate to SelectPackageScreen
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => SelectPackageScreen(
                              patientName: widget.patientName,
                              recordType: widget.recordType,
                              selectedDate: selectedDate!,
                              selectedTime: selectedTime!,
                              selectedReminder: selectedReminder!,
                            ),
                          ),
                        );
                      },
                      child: const Text("Confirm"),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

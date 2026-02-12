import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../new_pages/explore_page_company.dart';
import '../new_pages/account_details_page.dart';
import '../new_pages/onboarding_screen_1.dart';

/* ===================== MAIN NAV ===================== */

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  final List<Widget> _pages = [
    const HomePage(),
    const ExplorePageCompany(userType: "company"),
    const Center(child: Text("My Doctor")),
    const Center(child: Text("Chat")),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: IndexedStack(index: _selectedIndex, children: _pages),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.black,
        shape: const CircleBorder(),
        onPressed: () {},
        child: const Icon(Icons.add, color: Colors.white),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar: BottomAppBar(
        height: 80,
        shape: const CircularNotchedRectangle(),
        notchMargin: 8,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _navItem(Icons.home_outlined, "Home", 0),
            _navItem(Icons.explore_outlined, "Explore", 1),
            const SizedBox(width: 40),
            _navItem(Icons.local_hospital_outlined, "My Doctor", 2),
            _navItem(Icons.chat_bubble_outline, "Chat", 3),
          ],
        ),
      ),
    );
  }

  Widget _navItem(IconData icon, String label, int index) {
    final active = _selectedIndex == index;

    return GestureDetector(
      onTap: () {
        if (index == 2) {
          // Navigate to onboarding screen when Doctor is clicked
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const OnboardingScreen1()),
          );
        } else {
          setState(() {
            _selectedIndex = index;
          });
        }
      },
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: active ? Colors.black : Colors.grey),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              fontWeight: active ? FontWeight.w600 : FontWeight.normal,
              color: active ? Colors.black : Colors.grey,
            ),
          ),
        ],
      ),
    );
  }
}
/* ===================== HOME ===================== */

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  String _getGreeting() {
    final h = DateTime.now().hour;
    if (h < 12) return "Good Morning,";
    if (h < 17) return "Good Afternoon,";
    return "Good Evening,";
  }

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final topDate = DateFormat('EEEE, MMM d').format(now);

    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.only(bottom: 140),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// HEADER
            Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          topDate,
                          style: const TextStyle(color: Colors.grey),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          _getGreeting(),
                          style: const TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 4),
                        const Text(
                          "Sarah.",
                          style: TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Icon(Icons.notifications_none),
                  const SizedBox(width: 10),
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const AccountDetailsPage(),
                        ),
                      );
                    },
                    child: const CircleAvatar(
                      radius: 18,
                      backgroundColor: Colors.black,
                      child: Icon(Icons.person, color: Colors.white),
                    ),
                  ),
                ],
              ),
            ),

            const DateRow(),
            const SizedBox(height: 20),
            const WeeklyStreakSection(),
            const SizedBox(height: 20),
            const MoodSection(),
            const SizedBox(height: 20),
            const DailyReflectionCard(),
            const SizedBox(height: 20),
            const ContinueJourney(),
          ],
        ),
      ),
    );
  }
}

/* ===================== DATE ROW ===================== */
class DateRow extends StatelessWidget {
  const DateRow({super.key});

  @override
  Widget build(BuildContext context) {
    final today = DateTime.now();
    final startOfWeek = today.subtract(Duration(days: today.weekday - 1));

    return SizedBox(
      height: 90,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: 5,
        itemBuilder: (context, index) {
          final date = startOfWeek.add(Duration(days: index));
          final isToday = DateUtils.isSameDay(date, today);

          return Container(
            width: 65,
            margin: const EdgeInsets.symmetric(horizontal: 6),
            decoration: BoxDecoration(
              color: isToday ? Colors.black : Colors.grey.shade100,
              borderRadius: BorderRadius.circular(18),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  DateFormat('EEE').format(date),
                  style: TextStyle(
                    color: isToday ? Colors.white : Colors.grey,
                    fontSize: 12,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  DateFormat('dd').format(date),
                  style: TextStyle(
                    color: isToday ? Colors.white : Colors.black,
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

/* ===================== STREAK ===================== */

class WeeklyStreakSection extends StatefulWidget {
  const WeeklyStreakSection({super.key});

  @override
  State<WeeklyStreakSection> createState() => _WeeklyStreakSectionState();
}

class _WeeklyStreakSectionState extends State<WeeklyStreakSection> {
  int streakCount = 0;

  @override
  void initState() {
    super.initState();
    _handleStreak();
  }

  Future<void> _handleStreak() async {
    final prefs = await SharedPreferences.getInstance();

    final savedStreak = prefs.getInt('streakCount') ?? 0;
    final lastLogin = prefs.getString('lastLoginDate');

    DateTime today = DateTime.now();
    DateTime todayOnly = DateTime(today.year, today.month, today.day);

    if (lastLogin != null) {
      DateTime lastDate = DateTime.parse(lastLogin);
      DateTime lastOnly = DateTime(lastDate.year, lastDate.month, lastDate.day);

      int diff = todayOnly.difference(lastOnly).inDays;

      if (diff == 0) {
        // Same day → do nothing
        streakCount = savedStreak;
      } else if (diff == 1) {
        // Next day → increase streak (NO LIMIT)
        streakCount = savedStreak + 1;

        await prefs.setInt('streakCount', streakCount);
        await prefs.setString('lastLoginDate', todayOnly.toIso8601String());
      } else {
        // Missed 1+ days → reset streak
        streakCount = 1;

        await prefs.setInt('streakCount', 1);
        await prefs.setString('lastLoginDate', todayOnly.toIso8601String());
      }
    } else {
      // First time login
      streakCount = 1;

      await prefs.setInt('streakCount', 1);
      await prefs.setString('lastLoginDate', todayOnly.toIso8601String());
    }

    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return card(
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                "Weekly Streak",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              Text(
                "$streakCount Days",
                style: const TextStyle(color: Colors.grey),
              ),
            ],
          ),
          const SizedBox(height: 12),
          const Text("🔥 You're on fire!"),
          const SizedBox(height: 10),
          Row(
            children: List.generate(
              7,
              (index) => Container(
                margin: const EdgeInsets.only(right: 6),
                width: 10,
                height: 10,
                decoration: BoxDecoration(
                  color: index < streakCount
                      ? Colors.black
                      : Colors.grey.shade300,
                  shape: BoxShape.circle,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/* ===================== MOOD ===================== */

class MoodSection extends StatelessWidget {
  const MoodSection({super.key});

  @override
  Widget build(BuildContext context) {
    final moods = ["😞", "😐", "🙂", "😊", "😁"];

    return card(
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "How are you feeling?",
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: moods
                .map(
                  (m) => Container(
                    width: 48,
                    height: 48,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: m == "😊" ? Colors.black : Colors.grey.shade200,
                      shape: BoxShape.circle,
                    ),
                    child: Text(
                      m,
                      style: TextStyle(
                        fontSize: 20,
                        color: m == "😊" ? Colors.white : Colors.black,
                      ),
                    ),
                  ),
                )
                .toList(),
          ),
        ],
      ),
    );
  }
}

/* ===================== DAILY REFLECTION ===================== */

class DailyReflectionCard extends StatelessWidget {
  const DailyReflectionCard({super.key});

  @override
  Widget build(BuildContext context) {
    return card(
      const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "TODAY'S FOCUS",
            style: TextStyle(fontSize: 12, color: Colors.grey),
          ),
          SizedBox(height: 6),
          Text(
            "Daily Reflection",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 4),
          Text(
            "3 min check-in to clear your mind",
            style: TextStyle(color: Colors.grey),
          ),
          SizedBox(height: 14),
          Text(
            "Begin Session →",
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}

/* ===================== CONTINUE ===================== */

class ContinueJourney extends StatelessWidget {
  const ContinueJourney({super.key});

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            "Continue your journey",
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          Text("View All", style: TextStyle(color: Colors.grey)),
        ],
      ),
    );
  }
}

/* ===================== CARD ===================== */

Widget card(Widget child) {
  return Container(
    margin: const EdgeInsets.symmetric(horizontal: 16),
    padding: const EdgeInsets.all(20),
    decoration: BoxDecoration(
      color: const Color(0xFFF3F4F6),
      borderRadius: BorderRadius.circular(20),
    ),
    child: child,
  );
}

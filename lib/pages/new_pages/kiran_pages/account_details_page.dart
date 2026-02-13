import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class AccountDetailsPage extends StatefulWidget {
  const AccountDetailsPage({super.key});

  @override
  State<AccountDetailsPage> createState() => _AccountDetailsPageState();
}

class _AccountDetailsPageState extends State<AccountDetailsPage> {
  bool isLoading = true;
  String errorMessage = "";

  String fullName = "";
  String email = "";
  String memberSince = "";

  final String baseUrl = "http://10.0.2.2:5000"; // Emulator URL
  final String firebaseUid = "REPLACE_WITH_REAL_FIREBASE_UID"; // 🔥 Important

  @override
  void initState() {
    super.initState();
    loadUser();
  }

  Future<void> loadUser() async {
    try {
      // Step 1️⃣ Get user_id using firebase UID
      final userIdRes = await http.post(
        Uri.parse("$baseUrl/get-user-id"),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({"firebaseUid": firebaseUid}),
      );

      if (userIdRes.statusCode != 200) {
        setState(() {
          errorMessage = "User not found";
          isLoading = false;
        });
        return;
      }

      final userId = jsonDecode(userIdRes.body)["userId"];

      // Step 2️⃣ Get full user details
      final userRes = await http.get(Uri.parse("$baseUrl/user/$userId"));

      if (userRes.statusCode != 200) {
        setState(() {
          errorMessage = "Failed to load profile";
          isLoading = false;
        });
        return;
      }

      final data = jsonDecode(userRes.body)["data"];

      setState(() {
        fullName = data["full_name"] ?? "";
        email = data["email"] ?? "";
        memberSince = data["created_at"]?.toString().substring(0, 10) ?? "";
        isLoading = false;
      });
    } catch (e) {
      setState(() {
        errorMessage = "Connection Error";
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const Scaffold(
        backgroundColor: Color(0xFFF5F5F5),
        body: Center(child: CircularProgressIndicator()),
      );
    }

    if (errorMessage.isNotEmpty) {
      return Scaffold(
        backgroundColor: const Color(0xFFF5F5F5),
        body: Center(
          child: Text(errorMessage, style: const TextStyle(fontSize: 16)),
        ),
      );
    }

    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            children: [
              const SizedBox(height: 15),

              // Top Bar
              Row(
                children: [
                  const Icon(Icons.arrow_back),
                  const Spacer(),
                  const Text(
                    "Account Details",
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                  const Spacer(),
                  const SizedBox(width: 24),
                ],
              ),

              const SizedBox(height: 25),

              // Profile Avatar
              CircleAvatar(
                radius: 45,
                backgroundColor: Colors.grey.shade300,
                child: Text(
                  fullName.isNotEmpty
                      ? fullName.substring(0, 2).toUpperCase()
                      : "U",
                  style: const TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              const SizedBox(height: 15),

              Text(
                fullName,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 6),

              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Text("Personal Account"),
              ),

              const SizedBox(height: 30),

              // =========================
              // ACCOUNT DETAILS CARD
              // =========================
              buildMainCard([
                buildField("Full Name", fullName),
                const SizedBox(height: 20),
                buildField("Email Address", email),
              ]),

              const SizedBox(height: 25),

              // =========================
              // ACCOUNT INFO CARD
              // =========================
              buildMainCard([
                const Text(
                  "Account Info",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 20),
                buildField("Member Since", memberSince),
              ]),

              const SizedBox(height: 25),

              // =========================
              // SETTINGS CARD (ONLY LOGO)
              // =========================
              buildMainCard([
                Row(
                  children: const [
                    Icon(Icons.settings, size: 22),
                    SizedBox(width: 8),
                    Text(
                      "Settings",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ]),

              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildMainCard(List<Widget> children) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(25),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: children,
      ),
    );
  }

  Widget buildField(String title, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 10),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
          decoration: BoxDecoration(
            color: const Color(0xFFF0F0F0),
            borderRadius: BorderRadius.circular(18),
          ),
          child: Text(value, style: const TextStyle(fontSize: 16)),
        ),
      ],
    );
  }
}

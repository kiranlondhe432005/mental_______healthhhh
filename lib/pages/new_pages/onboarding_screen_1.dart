import 'package:flutter/material.dart';
import 'onboarding_screen_2.dart';

class OnboardingScreen1 extends StatelessWidget {
  const OnboardingScreen1({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            children: [
              const SizedBox(height: 40),

              // CLEAN CIRCULAR IMAGE (NO BG COLOR)
              ClipOval(
                child: Image.asset(
                  "assets/images/onboard1.png",
                  width: 260,
                  height: 260,
                  fit: BoxFit.cover,
                  filterQuality: FilterQuality.high,
                ),
              ),

              const SizedBox(height: 40),

              const Text(
                "Find Trusted Doctors & Therapists",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 16),

              const Text(
                "Connect with verified professionals and start your wellness journey today.",
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Color.fromARGB(255, 85, 84, 84),
                  fontSize: 14,
                ),
              ),

              const Spacer(),

              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color.fromARGB(255, 239, 237, 237),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const OnboardingScreen2(),
                      ),
                    );
                  },
                  child: const Text(
                    "Get Started",
                    style: TextStyle(color: Colors.black),
                  ),
                ),
              ),

              const SizedBox(height: 20),

              GestureDetector(
                onTap: () => Navigator.pop(context),
                child: const Text(
                  "Skip",
                  style: TextStyle(color: Color.fromARGB(255, 0, 0, 0)),
                ),
              ),

              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }
}

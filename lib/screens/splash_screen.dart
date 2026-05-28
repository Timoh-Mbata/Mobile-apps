import 'dart:async';

import 'package:flutter/material.dart';
import 'package:omni_card_app/screens/home_screen.dart';
import '../screens/login_screen.dart';

import '../utils/app_colors.dart';
import '../utils/shell_screen_nav_bar.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {

  @override
  void initState() {
    super.initState();

    // Navigate after 4 seconds
    Timer(
      const Duration(seconds: 4),
          () {

        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => const LoginScreen(),
          ),
        );

      },
    );
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor: AppColors.darkBlue,

      body: Stack(
        children: [

          // Background image
          Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: NetworkImage(
                  "https://images.unsplash.com/photo-1516321318423-f06f85e504b3",
                ),
                fit: BoxFit.cover,
                opacity: 0.25,
              ),
            ),
          ),

          // Overlay
          Container(
            color: Colors.black.withOpacity(0.4),
          ),

          // Main Content
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,

              children: [

                // Logo Circle
                Container(
                  height: 130,
                  width: 130,

                  decoration: BoxDecoration(
                    color: AppColors.primaryGreen,
                    borderRadius: BorderRadius.circular(100),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.primaryGreen.withOpacity(0.5),
                        blurRadius: 20,
                        spreadRadius: 5,
                      ),
                    ],
                  ),

                  child: const Icon(
                    Icons.auto_awesome,
                    color: Colors.white,
                    size: 70,
                  ),
                ),

                const SizedBox(height: 30),

                // App Name
                const Text(
                  "Omni Digital",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 34,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1.2,
                  ),
                ),

                const SizedBox(height: 12),

                Text(
                  "AI • Analytics • Innovation",
                  style: TextStyle(
                    color: Colors.grey.shade300,
                    fontSize: 16,
                    letterSpacing: 1,
                  ),
                ),

                const SizedBox(height: 50),

                // Loading Indicator
                const CircularProgressIndicator(
                  color: AppColors.primaryGreen,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
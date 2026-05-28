import 'package:flutter/material.dart';

import '../utils/app_colors.dart';
import '../utils/shell_screen_nav_bar.dart';
import 'signup_screen.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor: AppColors.darkBlue,

      body: Stack(
        children: [

          // BACKGROUND IMAGE
          Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: NetworkImage(
                  "https://images.unsplash.com/photo-1516321318423-f06f85e504b3",
                ),
                fit: BoxFit.cover,
                opacity: 0.15,
              ),
            ),
          ),

          // DARK OVERLAY
          Container(
            color: Colors.black.withOpacity(0.4),
          ),

          // CONTENT
          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [

                  const SizedBox(height: 60),

                  // LOGO
                  Center(
                    child: Container(
                      height: 100,
                      width: 100,

                      decoration: BoxDecoration(
                        color: AppColors.primaryGreen,
                        borderRadius: BorderRadius.circular(30),
                      ),

                      child: const Icon(
                        Icons.lock_open,
                        color: Colors.white,
                        size: 50,
                      ),
                    ),
                  ),

                  const SizedBox(height: 40),

                  // TITLE
                  const Text(
                    "Welcome Back",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 34,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 10),

                  Text(
                    "Login to continue to Omni Digital",
                    style: TextStyle(
                      color: Colors.grey.shade300,
                      fontSize: 16,
                    ),
                  ),

                  const SizedBox(height: 50),

                  // EMAIL FIELD
                  TextField(
                    style: const TextStyle(color: Colors.white),

                    decoration: InputDecoration(

                      filled: true,
                      fillColor: Colors.white.withOpacity(0.08),

                      prefixIcon: const Icon(
                        Icons.email,
                        color: Colors.white70,
                      ),

                      hintText: "Email Address",

                      hintStyle: const TextStyle(
                        color: Colors.white70,
                      ),

                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(18),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  // PASSWORD FIELD
                  TextField(
                    obscureText: true,
                    style: const TextStyle(color: Colors.white),

                    decoration: InputDecoration(

                      filled: true,
                      fillColor: Colors.white.withOpacity(0.08),

                      prefixIcon: const Icon(
                        Icons.lock,
                        color: Colors.white70,
                      ),

                      hintText: "Password",

                      hintStyle: const TextStyle(
                        color: Colors.white70,
                      ),

                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(18),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),

                  const SizedBox(height: 16),

                  // FORGOT PASSWORD
                  Align(
                    alignment: Alignment.centerRight,

                    child: TextButton(
                      onPressed: () {},

                      child: const Text(
                        "Forgot Password?",
                        style: TextStyle(
                          color: AppColors.primaryGreen,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  // LOGIN BUTTON
                  SizedBox(
                    width: double.infinity,
                    height: 60,

                    child: ElevatedButton(

                      onPressed: () {

                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                            const MainScreenShell(),
                          ),
                        );

                      },

                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primaryGreen,

                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(18),
                        ),
                      ),

                      child: const Text(
                        "LOGIN",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                          letterSpacing: 1,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 30),

                  // DIVIDER
                  Row(
                    children: [

                      Expanded(
                        child: Divider(
                          color: Colors.grey.shade700,
                        ),
                      ),

                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 10),

                        child: Text(
                          "OR",
                          style: TextStyle(
                            color: Colors.grey.shade400,
                          ),
                        ),
                      ),

                      Expanded(
                        child: Divider(
                          color: Colors.grey.shade700,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 30),

                  // GOOGLE BUTTON
                  SizedBox(
                    width: double.infinity,
                    height: 58,

                    child: OutlinedButton(

                      onPressed: () {},

                      style: OutlinedButton.styleFrom(
                        side: BorderSide(
                          color: Colors.grey.shade700,
                        ),

                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(18),
                        ),
                      ),

                      child: const Row(
                        mainAxisAlignment: MainAxisAlignment.center,

                        children: [

                          Icon(
                            Icons.g_mobiledata,
                            color: Colors.white,
                            size: 35,
                          ),

                          SizedBox(width: 10),

                          Text(
                            "Continue with Google",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 40),

                  // SIGNUP LINK
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,

                    children: [

                      Text(
                        "Don't have an account?",
                        style: TextStyle(
                          color: Colors.grey.shade300,
                        ),
                      ),

                      TextButton(

                        onPressed: () {

                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                              const SignupScreen(),
                            ),
                          );

                        },

                        child: const Text(
                          "Sign Up",
                          style: TextStyle(
                            color: AppColors.primaryGreen,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
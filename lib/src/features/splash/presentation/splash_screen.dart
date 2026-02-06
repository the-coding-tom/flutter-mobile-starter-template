import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _navigateToNextScreen();
  }

  Future<void> _navigateToNextScreen() async {
    // Simulate a minimum splash screen display time
    await Future.delayed(const Duration(seconds: 2));
    if (mounted) {
      // Navigate to home (the router's redirect logic will handle auth redirection)
      context.go('/');
    }
  }

  @override
  Widget build(BuildContext context) {
    // Using the same warm off-white background as the login screen (Color(0xFFF6F5F1))
    const backgroundColor = Color(0xFFF6F5F1);

    // Logo colors
    const logoBackgroundColor = Color(0xFF1E1311);
    const logoTextColor = Color(0xFFF6F5F1);

    return Scaffold(
      backgroundColor: backgroundColor,
      body: Center(
        child: Container(
          width: 160,
          height: 160,
          decoration: BoxDecoration(
            color: logoBackgroundColor,
            borderRadius: BorderRadius.circular(32), // Scaled border radius
          ),
          alignment: Alignment.center,
          child: Text(
            'E',
            style: GoogleFonts.playfairDisplay(
              fontSize: 80, // Scaled font size
              color: logoTextColor,
              fontWeight: FontWeight.bold,
              // Adjust alignment if necessary, but Alignment.center usually works well for Text
            ),
          ),
        ),
      ),
    );
  }
}

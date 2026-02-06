import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';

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

    return Scaffold(
      backgroundColor: backgroundColor,
      body: Center(
        child: SizedBox(
          width: 200,
          height: 200,
          child: SvgPicture.asset(
            'assets/images/logo.svg',
            // Ensure the SVG renders correctly
          ),
        ),
      ),
    );
  }
}

import 'dart:async';
import 'package:contact_app/ui/home_screen.dart';
import 'package:contact_app/utils/app_colors.dart';
import 'package:flutter/material.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer(const Duration(seconds: 2), () {
      if (!mounted) return;
      Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (_) => const HomeScreen()),
      );
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
            backgroundColor: AppColors.DarkBlue,
            body: Center(
            child: Padding(
            padding: EdgeInsets.symmetric(horizontal: size.width * 0.1),
    child: Image.asset(
            'assets/images/route.png',
            width: (size.width * 0.55).clamp(150.0, 260.0),
            fit: BoxFit.contain,
          ),
        ),
      ),
    );
  }
}
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:flutter_animate/flutter_animate.dart';

import 'package:oil_system/views/search_screen.dart';

import 'intro_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Timer(const Duration(seconds: 5), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => IntroScreen()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    const Color primaryGreen = Color(0xFF236E40);
    const Color whiteColor = Colors.white;

    return Scaffold(
      backgroundColor: whiteColor,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            // Logo with bounce + fade animation
            Container(
              height: 125,
              width: 200,
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: AssetImage('assets/oil_system_logo.png'),
                  fit: BoxFit.contain,
                ),
              ),
            )
                .animate()
                .scale(
              duration: 700.ms,
              curve: Curves.easeOutBack,
            )
                .fadeIn(duration: 600.ms),

            const SizedBox(height: 28),

            Text(
              "Auto & Oil Center",
              style: GoogleFonts.poppins(
                fontSize: 22,
                fontWeight: FontWeight.w700,
                color: primaryGreen,
              ),
            )
                .animate()
                .fadeIn(duration: 900.ms)
                .slideY(begin: 0.2),

            const SizedBox(height: 8),

            Text(
              "Track your vehicle history smartly",
              style: GoogleFonts.poppins(
                fontSize: 14,
                fontWeight: FontWeight.w400,
                color: Colors.black54,
              ),
            )
                .animate()
                .fadeIn(duration: 1100.ms),

            const SizedBox(height: 40),

            // Rotating loader icon
            const Icon(
              FontAwesomeIcons.gear,
              color: primaryGreen,
              size: 36,
            )
                .animate(
              onPlay: (controller) => controller.repeat(),
            )
                .rotate(duration: 1.seconds),

            const SizedBox(height: 10),

            Text(
              "Loading...",
              style: GoogleFonts.poppins(
                color: primaryGreen,
                fontSize: 13,
                fontWeight: FontWeight.w500,
              ),
            )
                .animate()
                .fadeIn(duration: 1200.ms),
          ],
        ),
      ),
    );
  }
}

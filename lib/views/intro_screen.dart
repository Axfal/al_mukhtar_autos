import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import 'search_screen.dart';

class IntroScreen extends StatefulWidget {
  const IntroScreen({super.key});

  @override
  State<IntroScreen> createState() => _IntroScreenState();
}

class _IntroScreenState extends State<IntroScreen> {
  int currentIndex = 0;

  final Color primaryGreen = const Color(0xFF236E40);
  final Color whiteColor = Colors.white;

  final List<Map<String, dynamic>> introData = [
    {
      "title": "Welcome to AL MUKHTAR Autos & Oil Center",
      "subtitle":
      "Discover the easiest way to track your oil change history and manage your vehicle records.",
      "icon": FontAwesomeIcons.handshake,
    },
    {
      "title": "Book Services Quickly",
      "subtitle":
      "Schedule and manage oil changes and maintenance appointments with professionals in just a few taps.",
      "icon": FontAwesomeIcons.calendarCheck,
    },
    {
      "title": "Trusted Since 2017",
      "subtitle":
      "Professionally serving customers for 7+ years.\nAuthorized dealer of Toyota, ZIC, Shell, Pertomin & Puma.",
      "icon": FontAwesomeIcons.award,
    },
  ];

  void nextPage() {
    if (currentIndex < introData.length - 1) {
      setState(() {
        currentIndex++;
      });
    } else {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const SearchScreen()),
      );
    }
  }

  void skipIntro() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const SearchScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final data = introData[currentIndex];

    return Scaffold(
      backgroundColor: whiteColor,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 50),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Align(
              alignment: Alignment.topRight,
              child: GestureDetector(
                onTap: skipIntro,
                child: Container(
                  padding:
                  const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: primaryGreen),
                  ),
                  child: Text(
                    "Skip",
                    style: GoogleFonts.poppins(
                      color: primaryGreen,
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ).animate().fadeIn(duration: 600.ms).slideX(begin: 0.2),
            ),

            const SizedBox(height: 20),

            // APP LOGO
            Container(
              height: 120,
              width: 200,
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: AssetImage('assets/oil_system_logo.png'),
                  fit: BoxFit.contain,
                ),
              ),
            )
                .animate()
                .fadeIn(duration: 500.ms)
                .scale(curve: Curves.easeOutBack),

            const SizedBox(height: 25),

            // MAIN ICON
            Icon(
              data["icon"],
              size: 65,
              color: primaryGreen,
            )
                .animate()
                .fadeIn(duration: 700.ms)
                .slideY(begin: 0.3, curve: Curves.easeOut),

            const SizedBox(height: 22),

            // TITLE
            Text(
              data["title"],
              textAlign: TextAlign.center,
              style: GoogleFonts.poppins(
                fontSize: 22,
                fontWeight: FontWeight.w700,
                color: primaryGreen,
              ),
            )
                .animate()
                .fadeIn(duration: 700.ms)
                .slideY(begin: 0.2),

            const SizedBox(height: 12),

            // SUBTITLE
            Text(
              data["subtitle"],
              textAlign: TextAlign.center,
              style: GoogleFonts.poppins(
                fontSize: 14,
                fontWeight: FontWeight.w400,
                color: Colors.black54,
              ),
            ).animate().fadeIn(duration: 900.ms),

            // ⭐ SHOW BRAND LOGOS ONLY ON LAST PAGE
            if (currentIndex == 2) ...[
              const SizedBox(height: 20),

              // ROW 1
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _buildBrandLogo("petromin.png"),
                  _buildBrandLogo("puma.png"),
                  _buildBrandLogo("shell.png"),
                ],
              )
                  .animate()
                  .fadeIn(duration: 600.ms)
                  .slideY(begin: 0.2),

              const SizedBox(height: 12),

              // ROW 2
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _buildBrandLogo("toyota.png"),
                  _buildBrandLogo("zic.png"),
                ],
              )
                  .animate()
                  .fadeIn(duration: 700.ms)
                  .slideY(begin: 0.2),
            ],

            const Spacer(),

            // PAGE INDICATORS
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                introData.length,
                    (index) => AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  height: 8,
                  width: currentIndex == index ? 22 : 8,
                  decoration: BoxDecoration(
                    color: currentIndex == index
                        ? primaryGreen
                        : primaryGreen.withOpacity(0.4),
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 25),

            // NEXT BUTTON
            GestureDetector(
              onTap: nextPage,
              child: Container(
                height: 48,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: primaryGreen,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Center(
                  child: Text(
                    currentIndex == introData.length - 1
                        ? "Get Started"
                        : "Next",
                    style: GoogleFonts.poppins(
                      fontSize: 16,
                      color: whiteColor,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            )
                .animate()
                .fadeIn(duration: 800.ms)
                .slideY(begin: 0.2),

            const SizedBox(height: 18),
          ],
        ),
      ),
    );
  }
}

// ⭐ BRANDS LOGO BUILDER
Widget _buildBrandLogo(String imageName) {
  return Padding(
    padding: const EdgeInsets.symmetric(horizontal: 10),
    child: Column(
      children: [
        Container(
          height: 45,
          width: 55,
          decoration: BoxDecoration(
            image: DecorationImage(
              image: AssetImage('assets/$imageName'),
              fit: BoxFit.contain,
            ),
          ),
        ),
      ],
    ),
  );
}

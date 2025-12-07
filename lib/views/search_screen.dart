import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:provider/provider.dart';

import '../provider/app_provider.dart';
import 'detail_screen.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _controller = TextEditingController();

  Future<void> _searchVehicle() async {
    final query = _controller.text.trim();
    final provider = Provider.of<AppProvider>(context, listen: false);

    if (query.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
        content: Text("Please enter vehicle number"),
        backgroundColor: Colors.redAccent,
      ));
      return;
    }

    await provider.searchVehicle(query);

    if (!mounted) return;

    if (provider.vehicleSearchStatus == Status.success &&
        provider.vehicleSearchResult != null) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const DetailScreen()),
      );
    }
    else {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text(provider.vehicleSearchError),
        backgroundColor: Colors.redAccent,
      ));
    }
  }

  @override
  Widget build(BuildContext context) {
    const Color primaryGreen = Color(0xFF236E40);
    const Color whiteColor = Colors.white;

    final provider = Provider.of<AppProvider>(context);

    return Scaffold(
      backgroundColor: whiteColor,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 16),
          child: SingleChildScrollView(
            child: Column(
              children: [
                const SizedBox(height: 25),

                // Logo
                Container(
                  height: 105,
                  width: 200,
                  decoration: const BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage('assets/oil_system_logo.png'),
                      fit: BoxFit.contain,
                    ),
                  ),
                ).animate().slideY(begin: -0.5, duration: 400.ms).fadeIn(),

                const SizedBox(height: 10),
                Text(
                  "Search Vehicle",
                  style: GoogleFonts.poppins(
                    fontSize: 25,
                    fontWeight: FontWeight.w700,
                    color: primaryGreen,
                  ),
                ).animate().fadeIn(duration: 500.ms),

                const SizedBox(height: 6),
                Text(
                  "Enter registered vehicle number to proceed",
                  style: GoogleFonts.poppins(
                      fontSize: 14, color: Colors.black54),
                  textAlign: TextAlign.center,
                ),

                const SizedBox(height: 100),

                // TextField
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 14),
                  decoration: BoxDecoration(
                    color: whiteColor,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.07),
                        blurRadius: 14,
                        offset: const Offset(0, 5),
                      ),
                    ],
                  ),
                  child: TextField(
                    controller: _controller,
                    style: GoogleFonts.poppins(fontSize: 16),
                    decoration: InputDecoration(
                      hintText: "Enter Vehicle Number",
                      hintStyle: GoogleFonts.poppins(
                          color: Colors.grey.shade500, fontSize: 15),
                      border: InputBorder.none,
                      prefixIcon: Icon(FontAwesomeIcons.carSide,
                          color: primaryGreen, size: 20),
                    ),
                  ),
                ).animate().fadeIn(duration: 600.ms),

                const SizedBox(height: 32),

                // Search Button with Loader
                SizedBox(
                  width: double.infinity,
                  height: 58,
                  child: ElevatedButton.icon(
                    onPressed: provider.vehicleSearchStatus == Status.loading
                        ? null
                        : _searchVehicle,
                    icon: provider.vehicleSearchStatus == Status.loading
                        ? const SizedBox(
                      height: 22,
                      width: 22,
                      child: CircularProgressIndicator(
                          strokeWidth: 2, color: Colors.white),
                    )
                        : const Icon(FontAwesomeIcons.magnifyingGlass,
                        size: 18, color: whiteColor),
                    label: Text(
                      provider.vehicleSearchStatus == Status.loading
                          ? "Searching..."
                          : "Search",
                      style: GoogleFonts.poppins(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                          color: whiteColor),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: primaryGreen,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(18),
                      ),
                    ),
                  ).animate().scale(
                    begin: const Offset(0.9, 0.9),
                    duration: 300.ms,
                  ),
                ),

                const SizedBox(height: 35),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

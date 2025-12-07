import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:provider/provider.dart';

import 'invoice_screen.dart';
import '../model/vehicle_search_model.dart';
import '../provider/app_provider.dart';

class DetailScreen extends StatelessWidget {
  const DetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const Color primaryGreen = Color(0xFF206B45);
    const Color bgSoft = Color(0xFFF7F9F8);

    final appProvider = context.watch<AppProvider>();
    final vehicleDataList = appProvider.vehicleSearchResult?.data;

    if (vehicleDataList == null || vehicleDataList.isEmpty) {
      return Scaffold(
        backgroundColor: bgSoft,
        appBar: AppBar(
          centerTitle: true,
          backgroundColor: primaryGreen,
          elevation: 0,
          title: Text(
            "Vehicle Details",
            style: GoogleFonts.poppins(
              color: Colors.white,
              fontWeight: FontWeight.w600,
            ),
          ),
          leading: IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.white),
            onPressed: () => Navigator.pop(context),
          ),
        ),
        body: const Center(child: Text("No vehicle data available")),
      );
    }

    final firstVehicle = vehicleDataList.first;

    return Scaffold(
      backgroundColor: bgSoft,
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: primaryGreen,
        elevation: 0,
        title: Text(
          "Vehicle Details",
          style: GoogleFonts.poppins(
            color: Colors.white,
            fontWeight: FontWeight.w600,
          ),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Vehicle Plate Card
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 22),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(22),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black12.withOpacity(0.08),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                children: [
                  Text(
                    firstVehicle.carNo ?? "",
                    style: GoogleFonts.poppins(
                      fontSize: 34,
                      fontWeight: FontWeight.w800,
                      color: primaryGreen,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: primaryGreen.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      firstVehicle.carName ?? "",
                      style: GoogleFonts.poppins(
                        color: primaryGreen,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ).animate().fadeIn().slideY(begin: -0.25, duration: 450.ms),

            const SizedBox(height: 18),

            // Title Row
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Icon(FontAwesomeIcons.oilCan, color: primaryGreen, size: 18),
                const SizedBox(width: 8),
                Text(
                  "Oil Change History",
                  style: GoogleFonts.poppins(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: primaryGreen,
                  ),
                ),
              ],
            ).animate().fadeIn(),

            const SizedBox(height: 10),

            // List of all oil change records
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.only(top: 4),
                physics: const BouncingScrollPhysics(),
                itemCount: vehicleDataList.length,
                itemBuilder: (context, index) {
                  final item = vehicleDataList[index];

                  return GestureDetector(
                    onTap: () {
                      final String id = item.id.toString();
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => InvoiceScreen(id: id),
                        ),
                      );
                    },
                    child:
                        Container(
                            margin: const EdgeInsets.only(bottom: 16),
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(18),
                              border: Border.all(
                                color: Colors.black12.withOpacity(0.06),
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black12.withOpacity(0.04),
                                  blurRadius: 10,
                                  offset: const Offset(0, 3),
                                ),
                              ],
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Icon(
                                      FontAwesomeIcons.calendar,
                                      size: 15,
                                      color: primaryGreen,
                                    ),
                                    const SizedBox(width: 8),
                                    Text(
                                      item.dateReading ?? "",
                                      style: GoogleFonts.poppins(
                                        fontWeight: FontWeight.w700,
                                        fontSize: 15,
                                        color: primaryGreen,
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 12),
                                detailRow("Oil Type", item.oilName ?? ""),
                                detailRow(
                                  "Current Reading",
                                  item.currentReading ?? "",
                                ),
                                detailRow("Next Due", item.nextReading ?? ""),
                                if ((item.note ?? "").isNotEmpty)
                                  detailRow("Note", item.note ?? ""),
                              ],
                            ),
                          ).animate().slideX(begin: 0.25, duration: 400.ms)
                          ..fadeIn(duration: 300.ms * (index + 1)),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget detailRow(String title, String value) {
    const Color textColor = Colors.black87;
    const Color primaryGreen = Color(0xFF206B45);

    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 110,
            child: Text(
              "$title:",
              style: GoogleFonts.poppins(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: primaryGreen,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: GoogleFonts.poppins(fontSize: 13, color: textColor),
            ),
          ),
        ],
      ),
    );
  }
}

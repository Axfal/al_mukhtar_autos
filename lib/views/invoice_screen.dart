// ignore_for_file: avoid_print

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:provider/provider.dart';
import '../provider/app_provider.dart';

class InvoiceScreen extends StatefulWidget {
  final String id;
  const InvoiceScreen({super.key, required this.id});

  @override
  State<InvoiceScreen> createState() => _InvoiceScreenState();
}

class _InvoiceScreenState extends State<InvoiceScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _fetchInvoice();
    });
  }

  Future<void> _fetchInvoice() async {
    final provider = context.read<AppProvider>();
    await provider.fetchVehicleInvoice(widget.id);
  }

  @override
  Widget build(BuildContext context) {
    const primaryGreen = Color(0xFF236E40);
    const darkText = Colors.black87;
    const fadeText = Colors.black54;

    return Consumer<AppProvider>(
      builder: (context, provider, child) {
        final status = provider.vehicleInvoiceStatus;

        if (status == Status.loading) {
          return Scaffold(
            backgroundColor: Colors.grey.shade100,
            appBar: AppBar(
              backgroundColor: primaryGreen,
              elevation: 0,
              title: Text(
                "Invoice",
                style: GoogleFonts.poppins(
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
              leading: IconButton(
                onPressed: () => Navigator.pop(context),
                icon: const Icon(Icons.arrow_back, color: Colors.white),
              ),
            ),
            body: const Center(
              child: CupertinoActivityIndicator(color: Colors.black54),
            ),
          );
        }

        if (status == Status.error) {
          return Scaffold(
            backgroundColor: Colors.grey.shade100,
            appBar: AppBar(
              backgroundColor: primaryGreen,
              elevation: 0,
              title: Text(
                "Invoice",
                style: GoogleFonts.poppins(
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
              leading: IconButton(
                onPressed: () => Navigator.pop(context),
                icon: const Icon(Icons.arrow_back, color: Colors.white),
              ),
            ),
            body: Center(
              child: Text(
                provider.vehicleInvoiceError.isNotEmpty
                    ? provider.vehicleInvoiceError
                    : "Failed to load invoice data",
                style: GoogleFonts.poppins(fontSize: 16, color: Colors.red),
                textAlign: TextAlign.center,
              ),
            ),
          );
        }

        final invoice = provider.vehicleInvoiceResult;

        if (invoice?.data == null || invoice?.company == null) {
          return Scaffold(
            backgroundColor: Colors.grey.shade100,
            appBar: AppBar(
              backgroundColor: primaryGreen,
              elevation: 0,
              title: Text(
                "Invoice",
                style: GoogleFonts.poppins(
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
              leading: IconButton(
                onPressed: () => Navigator.pop(context),
                icon: const Icon(Icons.arrow_back, color: Colors.white),
              ),
            ),
            body: const Center(child: Text("No invoice data available")),
          );
        }

        final data = invoice!.data!;
        final company = invoice.company!;

        return Scaffold(
          backgroundColor: Colors.grey.shade100,
          appBar: AppBar(
            backgroundColor: primaryGreen,
            elevation: 0,
            title: Text(
              "Invoice",
              style: GoogleFonts.poppins(
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
            leading: IconButton(
              onPressed: () => Navigator.pop(context),
              icon: const Icon(Icons.arrow_back, color: Colors.white),
            ),
          ),
          body: SafeArea(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                // Company Header Card
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(22),
                    color: Colors.white,
                    border: Border.all(color: primaryGreen, width: 1.2),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.08),
                        blurRadius: 12,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      Icon(
                        FontAwesomeIcons.buildingColumns,
                        size: 48,
                        color: primaryGreen,
                      ),
                      const SizedBox(height: 10),
                      Text(
                        company.name ?? "",
                        textAlign: TextAlign.center,
                        style: GoogleFonts.poppins(
                          fontWeight: FontWeight.w700,
                          fontSize: 17,
                          color: primaryGreen,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        company.address ?? "",
                        textAlign: TextAlign.center,
                        style: GoogleFonts.poppins(
                          fontSize: 13,
                          color: darkText,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        "Contact: ${company.contact ?? ""}",
                        textAlign: TextAlign.center,
                        style: GoogleFonts.poppins(
                          fontSize: 13,
                          color: fadeText,
                        ),
                      ),
                    ],
                  ),
                ).animate().fadeIn().slideY(begin: -0.2, duration: 500.ms),

                const SizedBox(height: 20),

                sectionTitle("Vehicle Information", primaryGreen),
                buildInfoCard([
                  infoTile("Customer", data.customerName ?? ""),
                  dividerLine(),
                  infoTile("Phone", data.contactNo ?? ""),
                  dividerLine(),
                  infoTile("Vehicle Model", data.carName ?? ""),
                  dividerLine(),
                  infoTile("Vehicle Number", data.carNo ?? ""),
                ]),

                const SizedBox(height: 16),

                sectionTitle("Service Details", primaryGreen),
                buildInfoCard([
                  infoTile("Oil Type", data.oilName ?? ""),
                  dividerLine(),
                  infoTile("Current Reading", data.currentReading ?? ""),
                  dividerLine(),
                  infoTile("Next Due Reading", data.nextReading ?? ""),
                  dividerLine(),
                  infoTile("Date", data.dateReading ?? ""),
                  if ((data.note ?? "").isNotEmpty) ...[
                    dividerLine(),
                    infoTile("Note", data.note ?? ""),
                  ],
                ]),

                const SizedBox(height: 20),

                Center(
                  child: Text(
                    company.note ?? "",
                    textAlign: TextAlign.center,
                    style: GoogleFonts.poppins(
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                      color: fadeText,
                    ),
                  ).animate().fadeIn(duration: 600.ms),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget sectionTitle(String title, Color color) => Padding(
    padding: const EdgeInsets.only(bottom: 8),
    child: Row(
      children: [
        Icon(FontAwesomeIcons.clipboardList, color: color, size: 17),
        const SizedBox(width: 8),
        Text(
          title,
          style: GoogleFonts.poppins(
            fontSize: 16,
            color: color,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    ),
  );

  Widget buildInfoCard(List<Widget> children) => Container(
    width: double.infinity,
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(18),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.05),
          blurRadius: 10,
          offset: const Offset(0, 4),
        ),
      ],
    ),
    child: Column(children: children),
  ).animate().fadeIn().slideX(begin: 0.3);

  Widget infoTile(String label, String value) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 6),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "$label: ",
          style: GoogleFonts.poppins(
            fontWeight: FontWeight.w600,
            fontSize: 13,
            color: const Color(0xFF236E40),
          ),
        ),
        Expanded(
          child: Text(
            value,
            style: GoogleFonts.poppins(fontSize: 13, color: Colors.black87),
          ),
        ),
      ],
    ),
  );

  Widget dividerLine() => Container(
    height: 1,
    margin: const EdgeInsets.symmetric(vertical: 4),
    color: Colors.grey.shade300,
  );
}

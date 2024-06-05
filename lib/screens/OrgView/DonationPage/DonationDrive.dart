import 'dart:convert';

import 'package:cmsc_23_project/components/backArrow.dart';
import 'package:cmsc_23_project/components/org_navbar.dart';
import 'package:cmsc_23_project/models/donation_drive.dart';
import 'package:cmsc_23_project/models/donation_model.dart';
import 'package:cmsc_23_project/providers/donation_provider.dart';
import 'package:cmsc_23_project/screens/OrgView/DonationPage/donation-drive-list.dart';
import 'package:cmsc_23_project/providers/donation_drive_provider.dart';
import 'package:cmsc_23_project/screens/OrgView/DonationPage/qr_scan_page.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:qr_code_dart_scan/qr_code_dart_scan.dart';



class DonationDrivePage extends StatefulWidget {
  const DonationDrivePage({super.key});

  @override
  State<DonationDrivePage> createState() => _DonationDrivePageState();
}

class _DonationDrivePageState extends State<DonationDrivePage> {
  @override
  Widget build(BuildContext context) {
    final DonationDrive? drive = context.watch<DonationDriveProvider>().donationDriveViewedByOrg;
    return Scaffold(
      backgroundColor: const Color(0xFF23BE61),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 100),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const BackArrow(pageToNavigate: OrgNavigationpage()),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(0, 0, 10, 0),
                    child: ElevatedButton(
                      onPressed: () async {
                        final Result scanResult = await Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) {
                              return const QrScanPage();
                            },
                          ),
                        );
                    
                        if (mounted) {
                        await context.read<DonationProvider>().updateDonation(scanResult.text, 'complete');
                        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
                          content: Text('Donation Status updated to: "Complete" '),
                        ));
                        }
                      },
                      child: const Icon(
                        Icons.qr_code_scanner_outlined,
                        size: 35,
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Color(0xFF23BE61),
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),
      
            Padding(
              padding: const EdgeInsets.fromLTRB(35, 0, 35, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Donation Drive',
                    style: TextStyle(
                      color: Color(0xFFFFFFFF),
                      fontWeight: FontWeight.bold,
                      fontSize: 40,
                    ),
                  ),
                  Text(
                    drive?.name ?? "Name",
                    style: const TextStyle(
                      color: Color(0xFFFFFFFF),
                      fontWeight: FontWeight.bold,
                      fontSize: 40,
                    ),
                  ),
                ],
              ),
            ),


             const SizedBox(height: 20),

            // Call for donation drive list
            SizedBox(
              height: MediaQuery.of(context).size.height - 300, // Adjust the height as needed
              child: const DonationStatus(),
            ),
          ],
        ),
      ),
    );
  }
}

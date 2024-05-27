import 'package:cmsc_23_project/components/backArrow.dart';
import 'package:cmsc_23_project/components/navbar.dart';
import 'package:cmsc_23_project/pages/OrgView/DonationPage/donation-drive-list.dart';
import 'package:flutter/material.dart';


class DonationDrivePage extends StatefulWidget {
  const DonationDrivePage({super.key});

  @override
  State<DonationDrivePage> createState() => _DonationDrivePageState();
}

class _DonationDrivePageState extends State<DonationDrivePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF23BE61),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 100),

            const BackArrow(pageToNavigate: NavigationPage()),

             const SizedBox(height: 30),
      
            const Padding(
              padding: EdgeInsets.fromLTRB(35, 0, 0, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start, // Align text to the start (left)
                children: [
                  Text(
                    'Donation Drive',
                    style: TextStyle(
                      color: Color(0xFFFFFFFF),
                      fontWeight: FontWeight.bold,
                      fontSize: 40,
                    ),
                  ),
                  Text(
                    'Name',
                    style: TextStyle(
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

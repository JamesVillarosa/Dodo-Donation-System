import 'package:cmsc_23_project/components/backArrow.dart';
import 'package:cmsc_23_project/components/donor_navbar.dart';
import 'package:cmsc_23_project/screens/DonorView/homepage/affiliated_donations/affiliated-donation-list.dart';
import 'package:flutter/material.dart';


class AfflliatedDonation extends StatefulWidget {
  const AfflliatedDonation({super.key});

  @override
  State<AfflliatedDonation> createState() => _AfflliatedDonationState();
}

class _AfflliatedDonationState extends State<AfflliatedDonation> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF23BE61),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 100),

            const Padding(
             padding: EdgeInsets.fromLTRB(10, 0, 20, 0),
              child: BackArrow(pageToNavigate: DonorNavigationPage()),
            ),

             const SizedBox(height: 30),
      
            const Padding(
              padding: EdgeInsets.fromLTRB(35, 0, 20, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start, // Align text to the start (left)
                children: [
                  Text(
                    'Affiliated',
                    style: TextStyle(
                      color: Color(0xFFFFFFFF),
                      fontWeight: FontWeight.bold,
                      fontSize: 40,
                    ),
                  ),
                  Text(
                    'Donation Drives',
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
              height: MediaQuery.of(context).size.height - 200, // Adjust the height as needed
              child: const AffiliatedDrive(),
            ),
          ],
        ),
      ),
    );
  }
}
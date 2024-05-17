import 'package:cmsc_23_project/components/navbar.dart';
import 'package:cmsc_23_project/pages/DonorView/homepage/donationDrives.dart';
import 'package:flutter/material.dart';
import 'package:cmsc_23_project/components/backArrow.dart';

class DonorHome extends StatefulWidget {
  const DonorHome({Key? key});

  @override
  State<DonorHome> createState() => _DonorHomeState();
}

class _DonorHomeState extends State<DonorHome> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF23BE61),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 70),

            const BackArrow(pageToNavigate: NavigationPage()),

            const SizedBox(height: 50),
            Padding(
              padding: const EdgeInsets.fromLTRB(25, 0, 0, 0),
              // Display the name of the user
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Donation Drive',
                    style: TextStyle(
                      color: Color.fromARGB(255, 0, 0, 0),
                      fontWeight: FontWeight.bold,
                      fontSize: 40,
                    ),
                  ),
                  const SizedBox(height: 10), // Add some space between texts
                  const Text(
                    'Name',
                    style: TextStyle(
                      color: Color.fromARGB(255, 0, 0, 0),
                      fontWeight: FontWeight.bold,
                      fontSize: 40,
                    ),
                  ),
                ],
              ),
            ),
            // Cards for shortcuts
            // No backend needed here
            Padding(
              padding: const EdgeInsets.fromLTRB(25, 0, 25, 0),
              child: SizedBox(
                height: 30,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: [
                    const SizedBox(width: 5),
                  ],
                ),
              ),
            ),
            // Call for donation drive list
            SizedBox(
              height: MediaQuery.of(context).size.height - 300, // Adjust the height as needed
              child: const Flexible(
                child: DonationDrive(), // Assuming DonationDrive is the correct widget to be called here
              ),
            ),
          ],
        ),
      ),
    );
  }
}

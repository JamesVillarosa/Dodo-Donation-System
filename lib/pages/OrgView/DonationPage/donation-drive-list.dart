import 'package:cmsc_23_project/components/driveList.dart';
import 'package:flutter/material.dart';
import 'donor_profile_dropoff.dart'; // Assuming you have a DonorProfile page

class DonationStatus extends StatefulWidget {
  const DonationStatus({Key? key});

  @override
  State<DonationStatus> createState() => _DonationStatusState();
}

class _DonationStatusState extends State<DonationStatus> {
  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: const BorderRadius.only(
        topLeft: Radius.circular(30.0),
        topRight: Radius.circular(30.0),
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          return Container(
            color: Colors.white,
            height: constraints.maxHeight, // Fill available height
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Container(
                    color: Colors.white,
                    padding: const EdgeInsets.all(20.0),
                    child: const Row(
                      children: [
                        SizedBox(width: 5),
                        Text(
                          'Donors',
                          style: TextStyle(
                            fontSize: 25.0,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(width: 180),
                        Text(
                          'Filter',
                          style: TextStyle(
                            color: Color(0xFF3D3B40),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(width: 10),
                        Icon(Icons.filter_list),
                      ],
                    ),
                  ),
                  const SizedBox(height: 15),

                  // Wrap each DonationList with GestureDetector
                  GestureDetector(
                    onTap: () {
                      // Navigate to DonorProfile page
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => donor_profile_dropoff(),
                        ),
                      );
                    },
                    child: const DonationList(
                      donationTitle: "Donation By Name",
                      donationSubtitle: "Donation Status: ",
                    ),
                  ),

                  const SizedBox(height: 15),

                  GestureDetector(
                    onTap: () {
                      // Navigate to DonorProfile page
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => donor_profile_dropoff(),
                        ),
                      );
                    },
                    child: const DonationList(
                      donationTitle: "Donation By Name",
                      donationSubtitle: "Donation Status: ",
                    ),
                  ),

                  const SizedBox(height: 15),

                  GestureDetector(
                    onTap: () {
                      // Navigate to DonorProfile page
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => donor_profile_dropoff(),
                        ),
                      );
                    },
                    child: const DonationList(
                      donationTitle: "Donation By Name",
                      donationSubtitle: "Donation Status: ",
                    ),
                  ),

                  const SizedBox(height: 15),

                  GestureDetector(
                    onTap: () {
                      // Navigate to DonorProfile page
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => donor_profile_dropoff(),
                        ),
                      );
                    },
                    child: const DonationList(
                      donationTitle: "Donation By Name",
                      donationSubtitle: "Donation Status: ",
                    ),
                  ),

                  const SizedBox(height: 15),

                  GestureDetector(
                    onTap: () {
                      // Navigate to DonorProfile page
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => donor_profile_dropoff(),
                        ),
                      );
                    },
                    child: const DonationList(
                      donationTitle: "Donation By Name",
                      donationSubtitle: "Donation Status: ",
                    ),
                  ),
                  const SizedBox(height: 200),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

import 'package:cmsc_23_project/components/driveList.dart';
import 'package:flutter/material.dart';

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
                          'Donation Status',
                          style: TextStyle(
                            fontSize: 25.0,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(width: 90),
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

                  // long press to cancel donation

                  const DonationList(
                    donationTitle: "12-22-2022 | 11:30 AM",   // replace with appropriate data
                    donationSubtitle: "Organization Name/ ACRYONYM", // replace with appropriate data
                  ),

                  const SizedBox(height: 15),

                  const DonationList(
                    donationTitle: "12-22-2022 | 11:30 AM",  // replace with appropriate data
                    donationSubtitle: "Organization Name/ ACRYONYM", // replace with appropriate data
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


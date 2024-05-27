import 'package:cmsc_23_project/components/driveList.dart';
import 'package:flutter/material.dart';

class DonationDrive extends StatefulWidget {
  const DonationDrive({Key? key});

  @override
  State<DonationDrive> createState() => _DonationDriveState();
}

class _DonationDriveState extends State<DonationDrive> {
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
                          'Donation Drives',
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
                  const DonationList(
                    donationTitle: "Donation Drive Name",
                    donationSubtitle: "Organization Name that spearheaded the donation dive",
                  ),

                  const SizedBox(height: 15),

                  const DonationList(
                    donationTitle: "Donation Drive Name",
                    donationSubtitle: "Organization Name that spearheaded the donation dive",
                  ),

                  // Add more DonationList widgets here

                  
                  const SizedBox(height: 15),

                  const DonationList(
                    donationTitle: "Donation Drive Name",
                    donationSubtitle: "Organization Name that spearheaded the donation dive",
                  ),

                  
                  const SizedBox(height: 15),

                  const DonationList(
                    donationTitle: "Donation Drive Name",
                    donationSubtitle: "Organization Name that spearheaded the donation dive",
                  ),

                  
                  const SizedBox(height: 15),

                  const DonationList(
                    donationTitle: "Donation Drive Name",
                    donationSubtitle: "Organization Name that spearheaded the donation dive",
                  ),


                  
                  const SizedBox(height: 15),

                  const DonationList(
                    donationTitle: "Donation Drive Name",
                    donationSubtitle: "Organization Name that spearheaded the donation dive",
                  ),


                  
                  const SizedBox(height: 15),

                  const DonationList(
                    donationTitle: "Donation Drive Name",
                    donationSubtitle: "Organization Name that spearheaded the donation dive",
                  ),


                  
                  const SizedBox(height: 15),

                  const DonationList(
                    donationTitle: "Donation Drive Name",
                    donationSubtitle: "Organization Name that spearheaded the donation dive",
                  ),


                  
                  const SizedBox(height: 15),

                  const DonationList(
                    donationTitle: "Donation Drive Name",
                    donationSubtitle: "Organization Name that spearheaded the donation dive",
                  ),


                  
                  const SizedBox(height: 15),

                  const DonationList(
                    donationTitle: "Donation Drive Name",
                    donationSubtitle: "Organization Name that spearheaded the donation dive",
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


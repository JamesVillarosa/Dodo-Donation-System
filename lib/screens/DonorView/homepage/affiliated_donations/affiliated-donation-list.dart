import 'package:cmsc_23_project/components/donationList.dart';
import 'package:cmsc_23_project/screens/DonorView/homepage/affiliated_donations/donation-drive-details.dart';
import 'package:flutter/material.dart';
import 'package:cmsc_23_project/models/donation_drive.dart';
import 'package:provider/provider.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cmsc_23_project/providers/donation_provider.dart';
import 'package:cmsc_23_project/providers/donation_drive_provider.dart';
import 'package:cmsc_23_project/providers/user_auth_provider.dart';
import 'package:firebase_auth/firebase_auth.dart';

class AffiliatedDrive extends StatefulWidget {
  const AffiliatedDrive({Key? key});

  @override
  State<AffiliatedDrive> createState() => _AffiliatedDriveState();
}

class _AffiliatedDriveState extends State<AffiliatedDrive> {
  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: const BorderRadius.only(
        topLeft: Radius.circular(30.0),
        topRight: Radius.circular(30.0),
      ),
      child: Scaffold(
        body: FutureBuilder<QuerySnapshot<Map<String, dynamic>>>(
          future: context.watch<DonationProvider>().fetchUserDonations(FirebaseAuth.instance.currentUser!.uid),
          builder: (context, AsyncSnapshot<QuerySnapshot<Map<String, dynamic>>> snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            }
            if (snapshot.hasError) {
              return Text('Error: ${snapshot.error}');
            }

            final List<String> donationIds = snapshot.data!.docs.map((doc) => doc.id.toString()).toList();

            return FutureBuilder<List<QueryDocumentSnapshot<Map<String, dynamic>>>>(
              future: context.watch<DonationDriveProvider>().fetchUserDonationDrives(donationIds),
              builder: (context, AsyncSnapshot<List<QueryDocumentSnapshot<Map<String, dynamic>>>> snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (snapshot.hasError) {
                  return Text('Error: ${snapshot.error}');
                }

                final userDonationDrivesData = snapshot.data!.map((doc) => doc.data()).toList();

                return Container(
                  color: Colors.white,
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Container(
                          color: Colors.white,
                          padding: const EdgeInsets.only(top: 20.0, left: 20.0, right: 20.0),
                          child: Row(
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
                        Transform.translate(
                          offset: Offset(0, -30), // Adjust the vertical offset to move it upwards
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 20.0),
                            child: ListView.builder(
                              shrinkWrap: true, // Ensure that the ListView does not try to expand to infinity
                              physics: NeverScrollableScrollPhysics(), // Disable scrolling for the ListView
                              itemCount: userDonationDrivesData.length,
                              itemBuilder: (context, index) {
                                final donationDrive = userDonationDrivesData[index];
                                return Padding(
                                  padding: const EdgeInsets.only(bottom: 15.0),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.stretch,
                                    children: [
                                      GestureDetector(
                                        onTap: () {
                                          Navigator.push(
                                            context,
                                            MaterialPageRoute(
                                              builder: (context) =>
                                                  DonationDriveDetails(donationDrive['name'], donationDrive['description'], List.from(donationDrive['photos'])),
                                            ),
                                          );
                                        },
                                        child: DonationList(
                                          donationTitle: donationDrive["name"],
                                          donationSubtitle: donationDrive["description"],
                                        ),
                                      ),
                                    ],
                                  ),
                                );
                              },
                            ),
                          ),
                        ),
                        const SizedBox(height: 300),
                      ],
                    ),
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}

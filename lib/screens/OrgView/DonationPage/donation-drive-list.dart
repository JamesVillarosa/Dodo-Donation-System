import 'package:cmsc_23_project/models/donation_drive.dart';
import 'package:cmsc_23_project/providers/donation_drive_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'donor_profile_dropoff.dart';
import 'donor_profile_pickup.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class DonationStatus extends StatefulWidget {
  const DonationStatus({Key? key});

  @override
  State<DonationStatus> createState() => _DonationStatusState();
}

class _DonationStatusState extends State<DonationStatus> {
  late Future<List<Map<String, dynamic>>> _donationDataFuture;

  //TODO: replace this with api call one merged with missing user and donation api
  Future<List<Map<String, dynamic>>> _fetchDonationData(DonationDrive? drive) async {
    // Fetch donation data from Firestore based on donationsId
    List<Map<String, dynamic>> donations = [];
    if (drive == null) return [];
    for (String donationId in drive.donationsId) {
      DocumentSnapshot doc = await FirebaseFirestore.instance
          .collection('donations')
          .doc(donationId)
          .get();
      if (doc.exists) {
        donations.add(doc.data() as Map<String, dynamic>);
      }
    }
    return donations;
  }

  @override
  Widget build(BuildContext context) {
    DonationDrive? drive = context.read<DonationDriveProvider>().donationDriveViewedByOrg;
    _donationDataFuture = _fetchDonationData(drive);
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
            child: Column(
              children: [
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 10),
                  child: Text(
                    'Donors',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                Expanded(
                  child: FutureBuilder<List<Map<String, dynamic>>>(
                    future: _donationDataFuture,
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return const Center(child: CircularProgressIndicator());
                      } else if (snapshot.hasError) {
                        return const Center(child: Text('Error loading data'));
                      } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
                        return const Center(child: Text('No donations found'));
                      } else {
                        List<Map<String, dynamic>> donations = snapshot.data!;
                        return ListView.builder(
                          itemCount: donations.length,
                          itemBuilder: (context, index) {
                            final donation = donations[index];
                            final donationTitle = donation['name'] ?? 'Donation By Name';
                            final donationSubtitle = 'Donation Status: ${donation['status'] ?? 'Unknown'}';
                            final donationMode = donation['mode'];

                            return GestureDetector(
                              onTap: () {
                                // Navigate to different pages based on donation type or other logic
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => (donationMode == 'Drop-off')
                                        ? DonorProfileDropOff(donations[index])
                                        : DonorProfilePickUp(donations[index]),
                                  ),
                                );
                              },
                              child: DonationList(
                                donationTitle: donationTitle,
                                donationSubtitle: donationSubtitle,
                              ),
                            );
                          },
                        );
                      }
                    },
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class DonationList extends StatelessWidget {
  final String donationTitle;
  final String donationSubtitle;

  const DonationList({
    required this.donationTitle,
    required this.donationSubtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 7.5, horizontal: 20.0),
      padding: const EdgeInsets.all(15.0),
      decoration: BoxDecoration(
        color: Color(0xFF23BE61),
        borderRadius: BorderRadius.circular(10.0),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  donationTitle,
                  style: const TextStyle(
                    fontSize: 20.0,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  donationSubtitle,
                  style: const TextStyle(
                    fontSize: 15.0,
                  ),
                ),
              ],
            ),
          ),
          Container(
            width: 50,
            child: Material(
              shape: CircleBorder(),
              color: Color(0xFFFFFFFF),
              child: Padding(
                padding: const EdgeInsets.all(10.0),
                child: Icon(
                  Icons.volunteer_activism,
                  size: 35,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

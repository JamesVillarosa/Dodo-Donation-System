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

  //TODO: replace this with api call once merged with missing user and donation api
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
            height: constraints.maxHeight,
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Padding(
                        padding: EdgeInsets.only(right: 20.0),
                        child: Text(
                          'Donors',
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      ElevatedButton(
                        onPressed: () {
                          // Show Add Donation dialog
                          showDialog(
                            context: context,
                            builder: (BuildContext context) {
                              return AddDonationDialog(drive: drive);
                            },
                          );
                        },
                        child: const Text('Add Donation'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Color(0xFF23BE61),
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
                        ),
                      ),
                    ],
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
  final VoidCallback? onAddPressed;
  final bool showAddButton;

  const DonationList({
    required this.donationTitle,
    required this.donationSubtitle,
    this.onAddPressed,
    this.showAddButton = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 10),
      padding: const EdgeInsets.all(15.0),
      decoration: BoxDecoration(
        color: const Color(0xFF23BE61),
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
              shape: const CircleBorder(),
              color: const Color(0xFFFFFFFF),
              child: Padding(
                padding: const EdgeInsets.all(10.0),
                child: const Icon(
                  Icons.volunteer_activism,
                  size: 35,
                ),
              ),
            ),
          ),
          if (showAddButton)
            IconButton(
              icon: const Icon(Icons.add, color: Colors.white),
              onPressed: onAddPressed,
            ),
        ],
      ),
    );
  }
}


class AddDonationDialog extends StatelessWidget {
  final DonationDrive? drive;

  const AddDonationDialog({Key? key, required this.drive}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Dummy data for now
    List<Map<String, dynamic>> dummyDonations = [
      {'name': 'Donation 1', 'status': 'Pending', 'mode': 'Drop-off'},
      {'name': 'Donation 2', 'status': 'Completed', 'mode': 'Pick-up'},
    ];

    return AlertDialog(
      title: const Text('Add Donation'),
      content: SizedBox(
        width: double.maxFinite,
        child: ListView.builder(
          shrinkWrap: true,
          itemCount: dummyDonations.length,
          itemBuilder: (context, index) {
            final donation = dummyDonations[index];
            final donationTitle = donation['name'] ?? 'Donation By Name';
            final donationSubtitle = 'Donation Status: ${donation['status'] ?? 'Unknown'}';

            return DonationList(
              donationTitle: donationTitle,
              donationSubtitle: donationSubtitle,
              onAddPressed: () {
                // Logic to add donation to the drive
                // For now, show a snackbar as a placeholder
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('$donationTitle added to the drive')),
                );
              },
              showAddButton: true,
            );
          },
        ),
      ),
      actions: <Widget>[
        TextButton(
          child: const Text('Close'),
          onPressed: () {
            Navigator.of(context).pop();
          },
        ),
      ],
    );
  }
}

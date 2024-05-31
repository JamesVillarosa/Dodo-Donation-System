import 'package:cmsc_23_project/models/donation_drive.dart';
import 'package:cmsc_23_project/providers/donation_drive_provider.dart';
import 'package:cmsc_23_project/providers/user_auth_provider.dart';
import 'package:cmsc_23_project/providers/donation_provider.dart';
import 'package:cmsc_23_project/providers/organization_provider.dart';
import 'package:cmsc_23_project/providers/user_provider.dart';
import 'package:cmsc_23_project/models/donation_model.dart';
import 'package:cmsc_23_project/models/user_model.dart';
import 'package:cmsc_23_project/models/donation_drive.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'donor_profile_dropoff.dart';
import 'donor_profile_pickup.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class DonationStatus extends StatefulWidget {
  final String? driveID;
  const DonationStatus({Key? key, this.driveID});

  @override
  State<DonationStatus> createState() => _DonationStatusState();
}

class _DonationStatusState extends State<DonationStatus> {
  late Future<List<Map<String, dynamic>>> _donationDataFuture;

  //TODO: replace this with api call once merged with missing user and donation api
  Future<List<Map<String, dynamic>>> _fetchDonationData(
      DonationDrive? drive) async {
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
    DonationDrive? drive =
        context.read<DonationDriveProvider>().donationDriveViewedByOrg;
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
                  padding: const EdgeInsets.symmetric(
                      vertical: 10, horizontal: 20.0),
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
                          padding: const EdgeInsets.symmetric(
                              horizontal: 16.0, vertical: 8.0),
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 18),
                    child: FutureBuilder<List<Map<String, dynamic>>>(
                      future: _donationDataFuture,
                      builder: (context, snapshot) {
                        if (snapshot.connectionState ==
                            ConnectionState.waiting) {
                          return const Center(
                              child: CircularProgressIndicator());
                        } else if (snapshot.hasError) {
                          return const Center(
                              child: Text('Error loading data'));
                        } else if (!snapshot.hasData ||
                            snapshot.data!.isEmpty) {
                          return const Center(
                              child: Text('No donations found'));
                        } else {
                          List<Map<String, dynamic>> donations = snapshot.data!;
                          return ListView.builder(
                            itemCount: donations.length,
                            itemBuilder: (context, index) {
                              final donation = donations[index];
                              final donationTitle =
                                  donation['name'] ?? 'Donation By Name';
                              final donationSubtitle =
                                  'Donation Status: ${donation['status'] ?? 'Unknown'}';
                              final donationMode = donation['mode'];

                              return GestureDetector(
                                onTap: () {
                                  // Navigate to different pages based on donation type or other logic
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          (donationMode == 'Drop-off')
                                              ? DonorProfileDropOff(
                                                  donations[index])
                                              : DonorProfilePickUp(
                                                  donations[index]),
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
    return AlertDialog(
      title: const Text('Add Donation'),
      content: SizedBox(
        width: double.maxFinite,
        child: Consumer<UserAuthProvider>(
          builder: (context, userProvider, _) {
            final currentUser = userProvider.currentUser;
            if (currentUser == null) {
              return const Center(child: Text('No user logged in.'));
            }
            return FutureBuilder<QuerySnapshot<Map<String, dynamic>>>(
              future: context
                  .watch<OrganizationProvider>()
                  .fetchOrganizationByOwnerId(currentUser.uid),
              builder: (context, orgSnapshot) {
                if (orgSnapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (orgSnapshot.hasError) {
                  return Text('Error: ${orgSnapshot.error}');
                }
                if (!orgSnapshot.hasData || orgSnapshot.data!.docs.isEmpty) {
                  return const Center(child: Text('No organization found.'));
                }

                final orgID = orgSnapshot.data!.docs.first.id;

                return FutureBuilder<QuerySnapshot<Map<String, dynamic>>>(
                  future: context
                      .watch<DonationDriveProvider>()
                      .fetchDonationDriveByOrgId(orgID),
                  builder: (context, donationToOrgSnapshot) {
                    if (donationToOrgSnapshot.connectionState ==
                        ConnectionState.waiting) {
                      return const Center(child: CircularProgressIndicator());
                    }
                    if (donationToOrgSnapshot.hasError) {
                      return Text('Error: ${donationToOrgSnapshot.error}');
                    }

                    final donationDriveData =
                        donationToOrgSnapshot.data!.docs.first.data();
                    if (donationDriveData == null ||
                        donationDriveData['donationsId'] == null) {
                      // If donationsId is null, create an empty list
                      return _buildListView(context, orgID, []);
                    }

                    List<dynamic> donationsId =
                        donationDriveData['donationsId'];
                    return _buildListView(context, orgID, donationsId);
                  },
                );
              },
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

  Widget _buildListView(
      BuildContext context, String orgID, List<dynamic> donationsId) {
    return FutureBuilder<QuerySnapshot<Map<String, dynamic>>>(
      future: context
          .watch<DonationProvider>()
          .fetchDonationsforOrganization(orgID),
      builder: (context, donationSnapshot) {
        if (donationSnapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }
        if (donationSnapshot.hasError) {
          return Text('Error: ${donationSnapshot.error}');
        }

        final docs = donationSnapshot.data?.docs ?? [];

        return ListView.builder(
          shrinkWrap: true,
          itemCount: docs.length,
          itemBuilder: (context, index) {
            Donation donation =
                Donation.fromJson(docs[index].data() as Map<String, dynamic>);

            donation.id = docs[index].id;

            // Check if the donation ID is already in the donationsId array
            if (donationsId.contains(donation.id)) {
              // If the donation ID is already in the donationsId array, skip this donation
              return SizedBox.shrink();
            }

            return FutureBuilder<DocumentSnapshot<Map<String, dynamic>>>(
              future:
                  context.read<UserProvider>().fetchUserById(donation.source),
              builder: (context, userSnapshot) {
                if (userSnapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (userSnapshot.hasError) {
                  return Text('Error: ${userSnapshot.error}');
                }
                if (!userSnapshot.hasData || !userSnapshot.data!.exists) {
                  return const Text('Donor not found');
                }

                AppUser donor = AppUser.fromJson(
                    userSnapshot.data!.data() as Map<String, dynamic>);

                final donationTitle = "Donation by ${donor.firstName}";
                final donationSubtitle =
                    '${donor.userEmail} Status: ${donation.status}';

                return DonationList(
                  donationTitle: donationTitle,
                  donationSubtitle: donationSubtitle,
                  onAddPressed: () {
                    context
                        .read<DonationDriveProvider>()
                        .addDonationToDrive(drive!.id, donation.id);
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                          content: Text('$donationTitle added to the drive')),
                    );
                    Navigator.of(context).pop();
                  },
                  showAddButton: true,
                );
              },
            );
          },
        );
      },
    );
  }
}

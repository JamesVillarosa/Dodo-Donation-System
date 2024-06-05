import 'dart:io';

import 'package:another_telephony/telephony.dart';
import 'package:cmsc_23_project/api/notification_api.dart';
import 'package:cmsc_23_project/components/file_upload.dart';
import 'package:cmsc_23_project/models/donation_drive.dart';
import 'package:cmsc_23_project/models/organization.dart';
import 'package:cmsc_23_project/providers/donation_drive_provider.dart';
import 'package:cmsc_23_project/providers/donation_provider.dart';
import 'package:cmsc_23_project/providers/organization_provider.dart';
import 'package:cmsc_23_project/providers/storage_provider.dart';
import 'package:cmsc_23_project/providers/user_provider.dart';
import 'package:cmsc_23_project/models/donation_model.dart';
import 'package:cmsc_23_project/models/user_model.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import 'donor_profile_dropoff.dart';
import 'donor_profile_pickup.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:intl/intl.dart';

class DonationStatus extends StatefulWidget {
  const DonationStatus({
    Key? key,
  });

  @override
  State<DonationStatus> createState() => _DonationStatusState();
}

class _DonationStatusState extends State<DonationStatus> {
  @override
  Widget build(BuildContext context) {
    DonationDrive? drive = context.watch<DonationDriveProvider>().donationDriveViewedByOrg;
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
                  padding: const EdgeInsets.fromLTRB(20, 20, 20, 10),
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

                      Row(
                        children: [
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

                          SizedBox(width: 10),

                          GestureDetector(
                            onTap: () async {
                              final List<XFile> files = await ImagePicker().pickMultiImage(imageQuality: 50);

                              if (context.mounted) {
                                showDialog(
                                  context: context,
                                  builder: (context) {
                                    return AlertDialog(
                                      title: const Text('Adding photos to drive',  style: TextStyle(
                                        fontSize: 20.0, 
                                      ),),
                                      content: Container(
                                        height: 50, 
                                        width: 50,  
                                        child: const Center(
                                          child: CircularProgressIndicator(),
                                        ),
                                      ),
                                    );
                                  },
                                );
                              }


                              for (int i = 0; i < files.length; i++) {
                                if (context.mounted) {
                                  String? imageUrl = await context.read<StorageProvider>().addDonationDriveImage(File(files[i].path));
                                  if (imageUrl != null) {
                                    drive!.photos.add(imageUrl);
                                  }
                                  await context.read<DonationDriveProvider>().editDonationDrive(drive!);
                                }
                              }

                              if (context.mounted) {
                                Navigator.pop(context);
                              }
                            }, // on tap of the icon
                            child: const Icon(
                              Icons.upload_file,
                              size: 35,
                              color: Color(0xFF23BE61),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: Transform.translate(
                    offset: const Offset(0, -5), // Adjust the vertical offset to move it upwards
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(18, 0, 18, 0),
                      child: drive!.donationsId.isEmpty
                          ? const Center(
                              child: Text('No donations assigned'),
                            )
                          : FutureBuilder(
                              future: context.watch<DonationProvider>().fetchDonationsByIds(drive.donationsId),
                              builder: (BuildContext context, AsyncSnapshot<QuerySnapshot> snapshot) {
                                debugPrint('Building donations!');
                                if (!snapshot.hasData) {
                                  return const Center(
                                    child: CircularProgressIndicator(),
                                  );
                                } else {
                                  final docs = snapshot.data!.docs;
                                  return ListView.builder(
                                    itemCount: docs.length,
                                    itemBuilder: (context, index) {
                                      final donationData = docs[index].data() as Map<String, dynamic>;
                                      final Donation donation = Donation.fromJson(donationData);
                                      donation.id = docs[index].id;

                                      return FutureBuilder<DocumentSnapshot<Map<String, dynamic>>>(
                                        future: context.read<UserProvider>().fetchUserById(donation.source),
                                        builder: (context, userSnapshot) {
                                          if (userSnapshot.connectionState == ConnectionState.waiting) {
                                            return const Center(child: CircularProgressIndicator());
                                          }
                                          if (userSnapshot.hasError) {
                                            return Text('Error: ${userSnapshot.error}');
                                          }
                                          AppUser donor = AppUser.fromJson(userSnapshot.data!.data() as Map<String, dynamic>);

                                          return GestureDetector(
                                            onTap: () {
                                              // Navigate to different pages based on donation type or other logic
                                              Navigator.push(
                                                context,
                                                MaterialPageRoute(
                                                  builder: (context) => (donation.mode == 'Drop-off')
                                                      ? DonorProfileDropOff(donation, "donationDrive")
                                                      : DonorProfilePickUp(donation, "donationDrive"),
                                                ),
                                              );
                                            },
                                            child: DonationList(
                                              donationTitle: 'Donation by ${donor.firstName}',
                                              donationSubtitle: '${DateFormat('yyyy-MM-dd | HH:mm:ss').format(donation.date)} | Status: ${donation.status}',
                                            ),
                                          );
                                        },
                                      );
                                    },
                                  );
                                }
                              },
                            ),
                    ),
                  ),
                ),
                const SizedBox(height: 200),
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
        child: FutureBuilder(
          future: context.watch<OrganizationProvider>().fetchOrganizationByOwnerId(FirebaseAuth.instance.currentUser!.uid),
          builder: (BuildContext context, AsyncSnapshot<QuerySnapshot> snapshot) {
            if (!snapshot.hasData) {
              return const Center(
                child: CircularProgressIndicator(),
              );
            } else {
              final orgData = snapshot.data!.docs[0].data() as Map<String, dynamic>;
              final Organization org = Organization.fromMap({...orgData, 'id': snapshot.data!.docs[0].id});
              return FutureBuilder(
                future: context.watch<DonationProvider>().fetchDonationsforOrganization(org.id!),
                builder: (BuildContext context, AsyncSnapshot<QuerySnapshot> snapshot) {
                  if (!snapshot.hasData) {
                    return const Center(
                      child: CircularProgressIndicator(),
                    );
                  }

                  if (snapshot.data!.docs.isEmpty) {
                    return const Center(
                      child: Text('Looks like there are no donations yet'),
                    );
                  }

                  return _buildListView(snapshot.data!.docs, drive);
                },
              );
            }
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

  Widget _buildListView(List<QueryDocumentSnapshot> docs, DonationDrive? drive) {
    List<String> donationsId = drive?.donationsId ?? [];
    return ListView.builder(
      shrinkWrap: true,
      itemCount: docs.length,
      itemBuilder: (context, index) {
        Donation donation = Donation.fromJson(docs[index].data() as Map<String, dynamic>);

        donation.id = docs[index].id;

        // Check if the donation ID is already in the donationsId array
        if (donationsId.contains(donation.id)) {
          // If the donation ID is already in the donationsId array, skip this donation
          return const SizedBox.shrink();
        }

        return FutureBuilder<DocumentSnapshot<Map<String, dynamic>>>(
          future: context.read<UserProvider>().fetchUserById(donation.source),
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

            AppUser donor = AppUser.fromJson(userSnapshot.data!.data() as Map<String, dynamic>);

            final donationTitle = "Donation by ${donor.firstName}";
            final donationSubtitle = '${DateFormat('yyyy-MM-dd | HH:mm:ss').format(donation.date)} | Status: ${donation.status}';

            return DonationList(
              donationTitle: donationTitle,
              donationSubtitle: donationSubtitle,
              onAddPressed: () async {
                final Telephony telephony = Telephony.instance;
                bool? permissionsGranted = await telephony.requestPhoneAndSmsPermissions;

                final SmsSendStatusListener listener = (SendStatus status) {
                  print("SMS STATUS: ${status}");
                };

                await context.read<DonationDriveProvider>().addDonationToDrive(drive!.id, donation.id);
                drive.donationsId.add(donation.id!);
                await NotificationHelper.sendNotification(
                    title: "Donations", body: "One of your donations has been added to ${drive.name}", token: donor.token!);
                if (permissionsGranted ?? false) {
                  await telephony.sendSms(
                      to: donor.contactNumber, message: "One of your donations has been added to ${drive.name}", statusListener: listener);
                }
                if (context.mounted) {
                  context.read<DonationProvider>().refetchDonations();
                  context.read<DonationDriveProvider>().setViewedDonationDrive(drive);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('$donationTitle added to the drive')),
                  );
                  Navigator.of(context).pop();
                }
              },
              showAddButton: true,
            );
          },
        );
      },
    );
  }
}

import 'package:cmsc_23_project/components/backArrow.dart';
import 'package:cmsc_23_project/components/org_navbar.dart';
import 'package:cmsc_23_project/models/donation_model.dart';
import 'package:cmsc_23_project/models/organization.dart';
import 'package:cmsc_23_project/models/user_model.dart';
import 'package:cmsc_23_project/providers/organization_provider.dart';
import 'package:cmsc_23_project/providers/donation_provider.dart';
import 'package:cmsc_23_project/providers/user_provider.dart';
import 'package:cmsc_23_project/screens/OrgView/DonationPage/qr_scan_page.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:qr_code_dart_scan/qr_code_dart_scan.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'donor_profile_dropoff.dart';
import 'donor_profile_pickup.dart';
import 'package:intl/intl.dart';

class DonationsPage extends StatefulWidget {
  const DonationsPage({Key? key}) : super(key: key);

  @override
  State<DonationsPage> createState() => _DonationsPageState();
}

class _DonationsPageState extends State<DonationsPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF23BE61),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 100),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  BackArrow(
                      pageToNavigate:
                          OrgNavigationpage()), // Assuming this widget is defined somewhere
                  Padding(
                    padding: const EdgeInsets.fromLTRB(0, 0, 10, 0),
                    child: ElevatedButton(
                      onPressed: () async {
                        final Result scanResult = await Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const QrScanPage(),
                          ),
                        );

                        if (mounted) {
                          await context
                              .read<DonationProvider>()
                              .updateDonation(scanResult.text, 'complete');
                          ScaffoldMessenger.of(context)
                              .showSnackBar(const SnackBar(
                            content:
                                Text('Donation Status updated to: "Complete" '),
                          ));
                        }
                      },
                      child: const Icon(
                        Icons.qr_code_scanner_outlined,
                        size: 35,
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF23BE61),
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(
                            horizontal: 16.0, vertical: 8.0),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 30),
            Padding(
              padding: const EdgeInsets.fromLTRB(35, 0, 0, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text(
                    'Donations',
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
            SizedBox(
              height: MediaQuery.of(context).size.height - 200,
              child: const DonationPageStatus(),
            ),
          ],
        ),
      ),
    );
  }
}

class DonationPageStatus extends StatefulWidget {
  const DonationPageStatus({Key? key}) : super(key: key);

  @override
  State<DonationPageStatus> createState() => _DonationPageStatusState();
}

class _DonationPageStatusState extends State<DonationPageStatus> {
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
            height: constraints.maxHeight,
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 20, 20, 10),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: const [
                      Padding(
                        padding: EdgeInsets.only(right: 20.0),
                        child: Text(
                          'Donors',
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                Expanded(
                  child: Transform.translate(
                    offset: const Offset(0, -5),
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(18, 0, 18, 0),
                      child: FutureBuilder(
                        future: context
                            .watch<OrganizationProvider>()
                            .fetchOrganizationByOwnerId(
                                FirebaseAuth.instance.currentUser!.uid),
                        builder: (BuildContext context,
                            AsyncSnapshot<QuerySnapshot> snapshot) {
                          if (!snapshot.hasData) {
                            return const Center(
                              child: CircularProgressIndicator(),
                            );
                          } else {
                            final orgData = snapshot.data!.docs[0].data()
                                as Map<String, dynamic>;
                            final Organization org = Organization.fromMap(
                                {...orgData, 'id': snapshot.data!.docs[0].id});
                            return FutureBuilder(
                              future: context
                                  .watch<DonationProvider>()
                                  .fetchDonationsforOrganization(org.id!),
                              builder: (BuildContext context,
                                  AsyncSnapshot<QuerySnapshot> snapshot) {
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
                                      final donationData = docs[index].data()
                                          as Map<String, dynamic>;
                                      final Donation donation =
                                          Donation.fromJson(donationData);
                                      donation.id = docs[index].id;
                                      return FutureBuilder<
                                          DocumentSnapshot<
                                              Map<String, dynamic>>>(
                                        future: context
                                            .read<UserProvider>()
                                            .fetchUserById(donation.source),
                                        builder: (context, userSnapshot) {
                                          if (userSnapshot.connectionState ==
                                              ConnectionState.waiting) {
                                            return const Center(
                                                child:
                                                    CircularProgressIndicator());
                                          }
                                          if (userSnapshot.hasError) {
                                            return Text(
                                                'Error: ${userSnapshot.error}');
                                          }
                                          AppUser donor = AppUser.fromJson(
                                              userSnapshot.data!.data()
                                                  as Map<String, dynamic>);
                                          final donationTitle =
                                              "Donation by ${donor.firstName}";
                                          final donationSubtitle =
                                              '${DateFormat('yyyy-MM-dd | HH:mm:ss').format(donation.date)} | Status: ${donation.status}';
                                          return GestureDetector(
                                            onTap: () {
                                              Navigator.push(
                                                context,
                                                MaterialPageRoute(
                                                  builder: (context) =>
                                                      (donation.mode ==
                                                              'Drop-off')
                                                          ? DonorProfileDropOff(
                                                              donation,
                                                              "donations")
                                                          : DonorProfilePickUp(
                                                              donation,
                                                              "donations"),
                                                ),
                                              );
                                            },
                                            child: DonationList(
                                              donationTitle: donationTitle,
                                              donationSubtitle:
                                                  donationSubtitle,
                                            ),
                                          );
                                        },
                                      );
                                    },
                                  );
                                }
                              },
                            );
                          }
                        },
                      ),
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

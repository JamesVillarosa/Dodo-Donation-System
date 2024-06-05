import 'package:cmsc_23_project/components/donationList.dart';
import 'package:cmsc_23_project/providers/donation_provider.dart';
import 'package:cmsc_23_project/providers/user_auth_provider.dart';
import 'package:cmsc_23_project/providers/organization_provider.dart';
import 'package:cmsc_23_project/models/donation_model.dart';
import 'package:cmsc_23_project/models/organization.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:intl/intl.dart';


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
      child: Consumer<UserAuthProvider>(
        builder: (context, userProvider, _) {
          final currentUser = userProvider.currentUser;
          return Scaffold(
            body: FutureBuilder<QuerySnapshot<Map<String, dynamic>>>(
              future: context
                  .watch<DonationProvider>()
                  .fetchUserDonations(currentUser!.uid),
              builder: (context, AsyncSnapshot<QuerySnapshot<Map<String, dynamic>>> snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (snapshot.hasError) {
                  return Text('Error: ${snapshot.error}');
                }

                final docs = snapshot.data?.docs ?? [];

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
                              const SizedBox(width: 5),
                              const Text(
                                'Donation Status',
                                style: TextStyle(
                                  fontSize: 25.0,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Transform.translate(
                          offset: const Offset(0, -30), // Adjust the vertical offset to move it upwards
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 20.0), // Adjust padding as needed
                            child: ListView.builder(
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              itemCount: docs.length,
                              itemBuilder: (context, index) {
                                Donation donation = Donation.fromJson(
                                  docs[index].data() as Map<String, dynamic>
                                ); // Convert Firestore document data to a Donation object

                                donation.id = docs[index].id;

                                return FutureBuilder<DocumentSnapshot<Map<String, dynamic>>>(
                                  future: context
                                    .watch<OrganizationProvider>()
                                    .fetchOrganizationByOrgId(donation.target),
                                  builder: (context, AsyncSnapshot<DocumentSnapshot<Map<String, dynamic>>> orgSnapshot) {
                                    if (orgSnapshot.connectionState == ConnectionState.waiting) {
                                      return const Center(child: CircularProgressIndicator());
                                    }
                                    if (orgSnapshot.hasError) {
                                      return Text('Error: ${orgSnapshot.error}');
                                    }
                                    if (!orgSnapshot.hasData || !orgSnapshot.data!.exists) {
                                      return const Text('Organization not found');
                                    }

                                    // Access the organization data
                                    final organizationData = orgSnapshot.data!.data();
                                    // Ensure the organization data includes a 'name' field
                                    if (organizationData == null || !organizationData.containsKey('name')) {
                                      return const Text('Organization name not found');
                                    }

                                    // Create the Organization object
                                    final Organization organization = Organization.fromMap({
                                      ...organizationData,
                                      'id': orgSnapshot.data!.id,
                                    });

                                    return Padding(
                                      padding: const EdgeInsets.only(bottom: 15.0),
                                      child: GestureDetector(
                                        onLongPress: donation.status == "pending"
                                            ? () {
                                                var donationUpdate = context.read<DonationProvider>();
                                                donationUpdate.updateDonation(donation.id, "cancelled");
                                                ScaffoldMessenger.of(context).showSnackBar(
                                                  SnackBar(
                                                    content: Text('You cancelled your donation for ${organization.name}'),
                                                    duration: Duration(seconds: 4),
                                                  ),
                                                );
                                              }
                                            : () {
                                                ScaffoldMessenger.of(context).showSnackBar(
                                                  SnackBar(
                                                    content: Text('Sorry, you can only cancel orders that are still pending'),
                                                    duration: Duration(seconds: 4),
                                                  )
                                                );
                                              },
                                        child: DonationList(
                                          donationTitle: DateFormat('yyyy-MM-dd | HH:mm:ss').format(donation.date),
                                          donationSubtitle: "${organization.name} | Status: ${donation.status}",
                                        ),
                                      ),
                                    );
                                  },
                                );
                              },
                            ),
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
        },
      ),
    );
  }
}
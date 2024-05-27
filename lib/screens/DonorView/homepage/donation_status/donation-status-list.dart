import 'package:cmsc_23_project/components/donationList.dart';
import 'package:cmsc_23_project/providers/donation_provider.dart';
import 'package:cmsc_23_project/models/donation_model.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class DonationStatus extends StatefulWidget {
  const DonationStatus({Key? key});

  @override
  State<DonationStatus> createState() => _DonationStatusState();
}

class _DonationStatusState extends State<DonationStatus> {
  @override
  void initState() {
    super.initState();
    Provider.of<DonationProvider>(context, listen: false).fetchDonations();
  }

  @override
  Widget build(BuildContext context) {
    final donationProvider = Provider.of<DonationProvider>(context);
    final organizationStream = donationProvider.donations;

    return ClipRRect(
      borderRadius: const BorderRadius.only(
        topLeft: Radius.circular(30.0),
        topRight: Radius.circular(30.0),
      ),
      child: StreamBuilder<QuerySnapshot>(
        stream: organizationStream,
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return Center(
              child: Text("Error encountered! ${snapshot.error}"),
            );
          } else if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(
              child: CircularProgressIndicator(),
            );
          } else if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
            return Center(
              child: Text("No Organizations Found"),
            );
          } else {
            var docs = snapshot.data!.docs;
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
                    Transform.translate(
                      offset: Offset(0, -30), // Adjust the vertical offset to move it upwards
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20.0), // Adjust padding as needed
                        child: ListView.builder(
                          shrinkWrap: true,
                          physics: NeverScrollableScrollPhysics(),
                          itemCount: docs.length,
                          itemBuilder: (context, index) {
                            Donation donation = Donation.fromJson(
                              snapshot.data?.docs[index].data() as Map<String, dynamic>
                            ); // Convert Firestore document data to a Detail object
                            donation.id = snapshot.data?.docs[index].id;
                            if (donation.status == "pending") {
                              return GestureDetector(
                                onLongPress: () {
                                  var donationUpdate = context.read<DonationProvider>();
                                  donationUpdate.updateDonation(donation.id, "cancelled");
                                },
                                child: Padding(
                                  padding: const EdgeInsets.only(bottom: 15.0),
                                  child: DonationList(
                                    donationTitle: donation.date.toString(),
                                    donationSubtitle: donation.orgName,
                                  ),
                                ),
                              );
                            } else {
                              return Padding(
                                padding: const EdgeInsets.only(bottom: 15.0),
                                child: DonationList(
                                  donationTitle: donation.date.toString(),
                                  donationSubtitle: donation.orgName,
                                ),
                              );
                            }
                          },
                        ),
                      ),
                    ),
                    const SizedBox(height: 200),
                  ],
                ),
              ),
            );
          }
        },
      ),
    );
  }
}
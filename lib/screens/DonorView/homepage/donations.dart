import 'package:cmsc_23_project/components/donationList.dart';
import 'package:cmsc_23_project/providers/organization_provider.dart';
import 'package:cmsc_23_project/providers/user_auth_provider.dart';
import 'package:cmsc_23_project/screens/DonorView/donorDonates/DonorDonate.dart';
import 'package:cmsc_23_project/models/organization.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_messaging/firebase_messaging.dart';

class Donation extends StatefulWidget {
  const Donation({Key? key});

  @override
  State<Donation> createState() => _DonationState();
}

class _DonationState extends State<Donation> {
  @override
  void initState() {
    super.initState();
    Provider.of<OrganizationProvider>(context, listen: false).fetchOrganizations();
  }

  @override
  Widget build(BuildContext context) {
    final organizationProvider = Provider.of<OrganizationProvider>(context);
    final organizationStream = organizationProvider.organizations;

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
                            'Organizations',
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
                            Organization organization = Organization.fromMap(
                              docs[index].data() as Map<String, dynamic>
                            );
                            organization.id = docs[index].id;
                            if (organization.isApproved == true) {
                              if (organization.isOpen == true) {
                                return GestureDetector(
                                  onTap: () async {
                                    final String? userToken = await FirebaseMessaging.instance.getToken();
                                    print(userToken);

                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => DonorDonate(
                                          id: organization.id,
                                        ),
                                      ),
                                    );
                                  },
                                  child: Padding(
                                    padding: const EdgeInsets.only(bottom: 15.0),
                                    child: DonationList(
                                      donationTitle: organization.name,
                                      donationSubtitle: organization.about,
                                    ),
                                  ),
                                );
                              } else {
                                return GestureDetector(
                                  onTap: () {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                          content: Text('This organization is currently closed for donations')),
                                    );
                                  },
                                  child: Padding(
                                    padding: const EdgeInsets.only(bottom: 15.0),
                                    child: DonationList(
                                      donationTitle: organization.name,
                                      donationSubtitle: organization.about,
                                    ),
                                  ),
                                );
                              }
                            }
                            return SizedBox.shrink(); // Return an empty widget if not approved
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
import 'package:cmsc_23_project/components/back_arrow.dart';
import 'package:cmsc_23_project/screens/admin_view/adm_donors.dart';
import 'package:cmsc_23_project/screens/admin_view/adm_organizations.dart';
import 'package:flutter/material.dart';
import 'package:cmsc_23_project/models/user_model.dart';
import 'package:cmsc_23_project/models/donation_model.dart';
import 'package:cmsc_23_project/models/organization.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cmsc_23_project/providers/donation_provider.dart';
import 'package:cmsc_23_project/providers/organization_provider.dart';

class DonorExpanded extends StatefulWidget {
  final Map<String, dynamic> donor;

  const DonorExpanded({super.key, required this.donor});

  @override
  State<DonorExpanded> createState() => _DonorExpandedState();
}

class _DonorExpandedState extends State<DonorExpanded> {
  @override
  Widget build(BuildContext context) {
    AppUser donor = AppUser.fromJson(widget.donor as Map<String, dynamic>);
    String address = donor.address.join(', ');

    final header = Padding(
      padding: EdgeInsets.symmetric(
        horizontal: MediaQuery.of(context).size.width * 0.075,
        vertical: MediaQuery.of(context).size.height * 0.05,
      ),
      child: const Column(
        mainAxisAlignment: MainAxisAlignment.end,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 50),
          BackArrow(pageToNavigate: AdminDonors()),
          SizedBox(height: 30),
          Text(
            "PROFILE",
            style: TextStyle(
              color: Colors.white,
              fontSize: 40,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );

    final contactInformation = SizedBox(
      width: double.infinity,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Contact Information",
            style: TextStyle(
              color: Color(0xFF252525),
              fontWeight: FontWeight.w600,
              fontSize: 18,
            ),
          ),
          Row(
            children: [
              Expanded(
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 0, vertical: 5),
                  height: 0.8,
                  color: const Color(0xFF23BE61),
                ),
              ),
            ],
          ),
          // Email
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const Icon(
                Icons.email_outlined,
                size: 15,
                color: Color(0xFF23BE61),
              ),
              const SizedBox(width: 10),
              Text(
                donor.userEmail,
                style: const TextStyle(
                  color: Color(0xFF252525),
                  fontWeight: FontWeight.normal,
                  fontSize: 15,
                ),
              ),
            ],
          ),
          // Phone number
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const Icon(
                Icons.phone_outlined,
                size: 15,
                color: Color(0xFF23BE61),
              ),
              const SizedBox(width: 10),
              Text(
                donor.contactNumber,
                style: const TextStyle(
                  color: Color(0xFF252525),
                  fontWeight: FontWeight.normal,
                  fontSize: 15,
                ),
              ),
            ],
          ),
          // Address
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const Icon(
                Icons.map_outlined,
                size: 15,
                color: Color(0xFF23BE61),
              ),
              const SizedBox(width: 10),
              Text(
                address,
                style: const TextStyle(
                  color: Color(0xFF252525),
                  fontWeight: FontWeight.normal,
                  fontSize: 15,
                ),
              ),
            ],
          ),
        ],
      ),
    );

    final emptyList = Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: const [
          Text(
            "Looks like this user has not made any donations yet.",
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Color(0xFF252525),
            ),
          ),
        ],
      ),
    );

    return Scaffold(
      backgroundColor: const Color(0xFF23BE61),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          header,
          Expanded(
            flex: 3,
            child: ClipRRect(
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(20.0), // Make top-left corner rounded
                topRight: Radius.circular(20.0), // Make top-right corner rounded
              ),
              child: Container(
                width: double.infinity,
                color: Colors.white,
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: MediaQuery.of(context).size.width * 0.1,
                    vertical: MediaQuery.of(context).size.height * 0.05,
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      const Icon(
                        Icons.circle,
                        size: 150,
                        color: Color(0xFF23BE61),
                      ),
                      // Donor name
                      Text(
                        donor.firstName,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          color: Color(0xFF252525),
                          fontSize: 30,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 20),
                      Expanded(
                        child: SingleChildScrollView(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // Contact Information
                              contactInformation,
                              const SizedBox(height: 20),
                              const Text(
                                "Donations",
                                style: TextStyle(
                                  color: Color(0xFF252525),
                                  fontWeight: FontWeight.w600,
                                  fontSize: 18,
                                ),
                              ),
                              Row(
                                children: [
                                  Expanded(
                                    child: Container(
                                      margin: const EdgeInsets.symmetric(horizontal: 0, vertical: 5),
                                      height: 0.8,
                                      color: const Color(0xFF23BE61),
                                    ),
                                  ),
                                ],
                              ),
                              FutureBuilder<QuerySnapshot<Map<String, dynamic>>>(
                                future: context
                                    .watch<DonationProvider>()
                                    .fetchUserDonations(donor.id!),
                                builder: (context, snapshot) {
                                  if (snapshot.connectionState == ConnectionState.waiting) {
                                    return const Center(child: CircularProgressIndicator());
                                  }
                                  if (snapshot.hasError) {
                                    return Text('Error: ${snapshot.error}');
                                  }

                                  final donations = snapshot.data!.docs;

                                  if (donations.isEmpty) {
                                    return emptyList;
                                  }

                                  return Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: donations.map((doc) {
                                      Donation donation = Donation.fromJson(doc.data());
                                      return FutureBuilder<DocumentSnapshot<Map<String, dynamic>>>(
                                        future: context
                                            .watch<OrganizationProvider>()
                                            .fetchOrganizationByOrgId(donation.target),
                                        builder: (context, orgSnapshot) {
                                          if (orgSnapshot.connectionState == ConnectionState.waiting) {
                                            return const Center(child: CircularProgressIndicator());
                                          }
                                          if (orgSnapshot.hasError) {
                                            return Text('Error: ${orgSnapshot.error}');
                                          }
                                          if (!orgSnapshot.hasData || !orgSnapshot.data!.exists) {
                                            return const Text('Organization not found');
                                          }

                                          final organizationData = orgSnapshot.data!.data();
                                          if (organizationData == null || !organizationData.containsKey('name')) {
                                            return const Text('Organization name not found');
                                          }

                                          final Organization organization = Organization.fromMap({
                                            ...organizationData,
                                            'id': orgSnapshot.data!.id,
                                          });

                                          return Card(
                                            color: const Color(0xFF23BE61),
                                            elevation: 1,
                                            margin: const EdgeInsets.symmetric(vertical: 6),
                                            child: ListTile(
                                              leading: const Icon(
                                                Icons.favorite,
                                                color: Colors.white,
                                                size: 45,
                                              ),
                                              title: Text(
                                                organization.name.toUpperCase(),
                                                maxLines: 1,
                                                overflow: TextOverflow.ellipsis,
                                                style: const TextStyle(
                                                  color: Color(0xFFFFFFFF),
                                                  fontSize: 21,
                                                  fontWeight: FontWeight.w600,
                                                ),
                                              ),
                                              subtitle: Text(
                                                DateFormat('yyyy-MM-dd HH:mm:ss').format(donation.date),
                                                style: const TextStyle(
                                                  color: Color(0xFFFFFFFF),
                                                  fontSize: 15,
                                                  fontWeight: FontWeight.w300,
                                                ),
                                              ),
                                              // trailing: const Icon(
                                              //   Icons.arrow_forward_ios_rounded,
                                              //   color: Colors.white,
                                              //   size: 20,
                                              // ),
                                              // onTap: () {
                                              //   // Navigate to donation details page
                                              // },
                                            ),
                                          );
                                        },
                                      );
                                    }).toList(),
                                  );
                                },
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
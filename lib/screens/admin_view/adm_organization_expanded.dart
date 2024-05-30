import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cmsc_23_project/components/back_arrow.dart';
import 'package:cmsc_23_project/models/donation_drive.dart';
import 'package:cmsc_23_project/models/organization.dart';
import 'package:cmsc_23_project/models/user_model.dart';
import 'package:cmsc_23_project/providers/donation_drive_provider.dart';
import 'package:cmsc_23_project/providers/user_provider.dart';
import 'package:cmsc_23_project/screens/admin_view/adm_organizations.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class OrganizationExpanded extends StatefulWidget {
  final Organization organization;

  const OrganizationExpanded({super.key, required this.organization});

  @override
  State<OrganizationExpanded> createState() => _OrganizationExpandedState();
}

class _OrganizationExpandedState extends State<OrganizationExpanded> {
  @override
  Widget build(BuildContext context) {
    Organization organization = widget.organization;

    String proofOfLegitimacy = organization.proofOfLegitimacy;

    final header = Expanded(
      flex: 1,
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: MediaQuery.of(context).size.width * 0.075,
          vertical: MediaQuery.of(context).size.height * 0.05,
        ),
        child: const Column(
          mainAxisAlignment: MainAxisAlignment.end,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            BackArrow(pageToNavigate: AdminOrganization()),
            Flexible(
              child: Text(
                "PROFILE",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 40,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );

    final legitimacyProof = SizedBox(
      width: double.infinity,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Proof of Legitimacy",
            style: TextStyle(color: Color(0xFF252525), fontWeight: FontWeight.w600, fontSize: 18),
          ),
          Row(
            children: [
              Expanded(
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 0, vertical: 5),
                  height: 0.8,
                  color: const Color(0xFF23BE61),
                ),
              )
            ],
          ),
          Image.network(proofOfLegitimacy),
        ],
      ),
    );

    final emptyList = Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            textAlign: TextAlign.center,
            "Looks like this organization does not have any initiatives yet.",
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
          Expanded(
            flex: 1,
            child: Flexible(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // header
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
                              Expanded(
                                child: Column(
                                  children: [
                                    const Icon(
                                      Icons.circle,
                                      size: 150,
                                      color: Color(0xFF23BE61),
                                    ),

                                    // Organization name
                                    Text(
                                      textAlign: TextAlign.center,
                                      organization.name,
                                      style: const TextStyle(
                                        color: Color(0xFF252525),
                                        fontSize: 30,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),

                                    const SizedBox(
                                      height: 20,
                                    ),
                                    Expanded(
                                      child: SingleChildScrollView(
                                        child: Column(
                                          children: [
                                            // Contact Information
                                            FutureBuilder(
                                              future: context.watch<UserProvider>().fetchUserById(organization.owner),
                                              builder: (BuildContext context, AsyncSnapshot<DocumentSnapshot> snapshot) {
                                                if (!snapshot.hasData) {
                                                  return const Center(
                                                    child: CircularProgressIndicator(),
                                                  );
                                                } else {
                                                  final userData = snapshot.data!.data() as Map<String, dynamic>;
                                                  final user = AppUser.fromJson(userData);

                                                  return SizedBox(
                                                    width: double.infinity,
                                                    child: Column(
                                                      crossAxisAlignment: CrossAxisAlignment.start,
                                                      children: [
                                                        const Text(
                                                          "Contact Information",
                                                          style: TextStyle(color: Color(0xFF252525), fontWeight: FontWeight.w600, fontSize: 18),
                                                        ),

                                                        Row(
                                                          children: [
                                                            Expanded(
                                                              child: Container(
                                                                margin: const EdgeInsets.symmetric(horizontal: 0, vertical: 5),
                                                                height: 0.8,
                                                                color: const Color(0xFF23BE61),
                                                              ),
                                                            )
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
                                                            const SizedBox(
                                                              width: 10,
                                                            ),
                                                            Text(
                                                              user.userEmail,
                                                              style: const TextStyle(color: Color(0xFF252525), fontWeight: FontWeight.normal, fontSize: 15),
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
                                                            const SizedBox(
                                                              width: 10,
                                                            ),
                                                            Text(
                                                              user.contactNumber,
                                                              style: const TextStyle(color: Color(0xFF252525), fontWeight: FontWeight.normal, fontSize: 15),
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
                                                            const SizedBox(
                                                              width: 10,
                                                            ),
                                                            Text(
                                                              "${user.address[0]}\n${user.address[1]}",
                                                              style: const TextStyle(color: Color(0xFF252525), fontWeight: FontWeight.normal, fontSize: 15),
                                                            ),
                                                          ],
                                                        ),
                                                      ],
                                                    ),
                                                  );
                                                }
                                              },
                                            ),

                                            const SizedBox(
                                              height: 20,
                                            ),

                                            // Proof of Legitimacy
                                            legitimacyProof,

                                            const SizedBox(
                                              height: 20,
                                            ),

                                            SingleChildScrollView(
                                              child: SizedBox(
                                                width: double.infinity,
                                                child: Column(
                                                  crossAxisAlignment: CrossAxisAlignment.start,
                                                  children: [
                                                    const Text(
                                                      "Initiatives",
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
                                                    SizedBox(
                                                      width: double.infinity,
                                                      child: Padding(
                                                        padding: const EdgeInsets.symmetric(horizontal: 16.0),
                                                        child: FutureBuilder(
                                                          future: context.watch<DonationDriveProvider>().fetchDonationDrivesByOrganizationId(organization.id!),
                                                          builder: (BuildContext context, AsyncSnapshot<QuerySnapshot> snapshot) {
                                                            if (!snapshot.hasData) {
                                                              return const Center(
                                                                child: CircularProgressIndicator(),
                                                              );
                                                            } else {
                                                              final docs = snapshot.data!.docs;
                                                              return docs.isEmpty
                                                                  ? emptyList // Provide appropriate fallback UI for empty list
                                                                  : Column(
                                                                      crossAxisAlignment: CrossAxisAlignment.start,
                                                                      children: [
                                                                        ...docs.map((doc) {
                                                                          final DonationDrive drive = DonationDrive.fromMap(doc.data() as Map<String, dynamic>);

                                                                          return Card(
                                                                            color: const Color(0xFF23BE61),
                                                                            elevation: 1,
                                                                            margin: const EdgeInsets.symmetric(vertical: 6),
                                                                            child: ListTile(
                                                                              leading: const Icon(
                                                                                Icons.handshake,
                                                                                color: Colors.white,
                                                                                size: 50,
                                                                              ),
                                                                              title: Text(
                                                                                drive.name,
                                                                                maxLines: 1,
                                                                                overflow: TextOverflow.ellipsis,
                                                                                style: const TextStyle(
                                                                                  color: Color(0xFFFFFFFF),
                                                                                  fontSize: 21,
                                                                                  fontWeight: FontWeight.w600,
                                                                                ),
                                                                              ),
                                                                              trailing: const Icon(
                                                                                Icons.arrow_forward_ios_rounded,
                                                                                color: Colors.white,
                                                                                size: 20,
                                                                              ),
                                                                              onTap: () {
                                                                                // Navigate to initiative details page
                                                                              },
                                                                            ),
                                                                          );
                                                                        })
                                                                      ],
                                                                    );
                                                            }
                                                          },
                                                        ),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ],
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
            ),
          ),
        ],
      ),
    );
  }
}

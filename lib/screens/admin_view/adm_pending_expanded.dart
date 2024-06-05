import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cmsc_23_project/components/back_arrow.dart';
import 'package:cmsc_23_project/models/organization.dart';
import 'package:cmsc_23_project/models/user_model.dart';
import 'package:cmsc_23_project/providers/organization_provider.dart';
import 'package:cmsc_23_project/providers/user_provider.dart';
import 'package:cmsc_23_project/screens/admin_view/adm_pending.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class PendingOrganization extends StatefulWidget {
  final Organization pendingOrg;

  const PendingOrganization({super.key, required this.pendingOrg});

  @override
  State<PendingOrganization> createState() => _PendingOrganizationState();
}

class _PendingOrganizationState extends State<PendingOrganization> {
  @override
  Widget build(BuildContext context) {
    Organization organization = widget.pendingOrg;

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
            BackArrow(pageToNavigate: AdminPending()),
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
            style: TextStyle(
                color: Color(0xFF252525),
                fontWeight: FontWeight.w600,
                fontSize: 18),
          ),
          Row(
            children: [
              Expanded(
                child: Container(
                  margin:
                      const EdgeInsets.symmetric(horizontal: 0, vertical: 5),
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

    return FutureBuilder(
      future: context.watch<UserProvider>().fetchUserById(organization.owner),
      builder:
          (BuildContext context, AsyncSnapshot<DocumentSnapshot> snapshot) {
        if (!snapshot.hasData) {
          return const Center(
            child: CircularProgressIndicator(),
          );
        } else {
          final userData = snapshot.data!.data() as Map<String, dynamic>;
          final user = AppUser.fromJson(userData);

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
                              topLeft: Radius.circular(
                                  20.0), // Make top-left corner rounded
                              topRight: Radius.circular(
                                  20.0), // Make top-right corner rounded
                            ),
                            child: Container(
                              width: double.infinity,
                              color: Colors.white,
                              child: Padding(
                                padding: EdgeInsets.symmetric(
                                  horizontal:
                                      MediaQuery.of(context).size.width * 0.1,
                                  vertical:
                                      MediaQuery.of(context).size.height * 0.05,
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
                                                  SizedBox(
                                                    width: double.infinity,
                                                    child: Column(
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .start,
                                                      children: [
                                                        const Text(
                                                          "Contact Information",
                                                          style: TextStyle(
                                                              color: Color(
                                                                  0xFF252525),
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w600,
                                                              fontSize: 18),
                                                        ),

                                                        Row(
                                                          children: [
                                                            Expanded(
                                                              child: Container(
                                                                margin: const EdgeInsets
                                                                    .symmetric(
                                                                    horizontal:
                                                                        0,
                                                                    vertical:
                                                                        5),
                                                                height: 0.8,
                                                                color: const Color(
                                                                    0xFF23BE61),
                                                              ),
                                                            )
                                                          ],
                                                        ),
                                                        // Email
                                                        Row(
                                                          crossAxisAlignment:
                                                              CrossAxisAlignment
                                                                  .center,
                                                          children: [
                                                            const Icon(
                                                              Icons
                                                                  .email_outlined,
                                                              size: 15,
                                                              color: Color(
                                                                  0xFF23BE61),
                                                            ),
                                                            const SizedBox(
                                                              width: 10,
                                                            ),
                                                            Text(
                                                              user.userEmail,
                                                              style: const TextStyle(
                                                                  color: Color(
                                                                      0xFF252525),
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .normal,
                                                                  fontSize: 15),
                                                            ),
                                                          ],
                                                        ),
                                                        // Phone number
                                                        Row(
                                                          crossAxisAlignment:
                                                              CrossAxisAlignment
                                                                  .center,
                                                          children: [
                                                            const Icon(
                                                              Icons
                                                                  .phone_outlined,
                                                              size: 15,
                                                              color: Color(
                                                                  0xFF23BE61),
                                                            ),
                                                            const SizedBox(
                                                              width: 10,
                                                            ),
                                                            Text(
                                                              user.contactNumber,
                                                              style: const TextStyle(
                                                                  color: Color(
                                                                      0xFF252525),
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .normal,
                                                                  fontSize: 15),
                                                            ),
                                                          ],
                                                        ),

                                                        // Address
                                                        Row(
                                                          crossAxisAlignment:
                                                              CrossAxisAlignment
                                                                  .center,
                                                          children: [
                                                            const Icon(
                                                              Icons
                                                                  .map_outlined,
                                                              size: 15,
                                                              color: Color(
                                                                  0xFF23BE61),
                                                            ),
                                                            const SizedBox(
                                                              width: 10,
                                                            ),
                                                            Text(
                                                              '${user.address[0]}\n${user.address[1]}',
                                                              style: const TextStyle(
                                                                  color: Color(
                                                                      0xFF252525),
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .normal,
                                                                  fontSize: 15),
                                                            ),
                                                          ],
                                                        ),
                                                      ],
                                                    ),
                                                  ),

                                                  const SizedBox(
                                                    height: 20,
                                                  ),
                                                  // Proof of Legitimacy
                                                  legitimacyProof,
                                                ],
                                              ),
                                            ),
                                          ),

                                          const SizedBox(
                                            height: 15,
                                          ),
                                          // Accept and Reject button
                                          Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceEvenly,
                                            children: [
                                              Expanded(
                                                child: SizedBox(
                                                  height: 60,
                                                  child: GestureDetector(
                                                    onTap: () {
                                                      // add reject logic here
                                                      organization.isApproved = false;
                                                      context.read<OrganizationProvider>().editOrganization(organization);
                                                      Navigator.pop(context);
                                                    },
                                                    child: Container(
                                                      padding: const EdgeInsets
                                                          .symmetric(
                                                          horizontal: 15),
                                                      decoration: BoxDecoration(
                                                        color: const Color
                                                            .fromARGB(
                                                            255, 208, 56, 56),
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(15),
                                                      ),
                                                      child: const Center(
                                                        child: Text(
                                                          "Reject",
                                                          style: TextStyle(
                                                            color: Colors.white,
                                                            fontWeight:
                                                                FontWeight.bold,
                                                            fontSize: 18,
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              ),
                                              const SizedBox(
                                                  width:
                                                      10), // Optional spacing between buttons
                                              Expanded(
                                                child: SizedBox(
                                                  height: 60,
                                                  child: GestureDetector(
                                                    onTap: () {
                                                      // add accept logic here
                                                      organization.isApproved = true;
                                                      context.read<OrganizationProvider>().editOrganization(organization);
                                                      Navigator.pop(context);
                                                    },
                                                    child: Container(
                                                      padding: const EdgeInsets
                                                          .symmetric(
                                                          horizontal: 15),
                                                      decoration: BoxDecoration(
                                                        color: const Color(
                                                            0xFF23BE61),
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(15),
                                                      ),
                                                      child: const Center(
                                                        child: Text(
                                                          "Accept",
                                                          style: TextStyle(
                                                            color: Colors.white,
                                                            fontWeight:
                                                                FontWeight.bold,
                                                            fontSize: 18,
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ],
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
      },
    );
  }
}

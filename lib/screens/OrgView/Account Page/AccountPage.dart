import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cmsc_23_project/components/userDeets.dart';
import 'package:cmsc_23_project/models/organization.dart';
import 'package:cmsc_23_project/models/user_model.dart';
import 'package:cmsc_23_project/providers/organization_provider.dart';
import 'package:cmsc_23_project/providers/user_provider.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class OrgProfile extends StatefulWidget {
  const OrgProfile({super.key});

  @override
  State<OrgProfile> createState() => _OrgProfileState();
}

class _OrgProfileState extends State<OrgProfile> {
  late Organization organization;
  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: context
          .watch<OrganizationProvider>()
          .fetchOrganizationByOwnerId(FirebaseAuth.instance.currentUser!.uid),
      builder: (BuildContext context, AsyncSnapshot<QuerySnapshot> snapshot) {
        if (!snapshot.hasData) {
          return const Center(
            child: CircularProgressIndicator(),
          );
        } else {
          final orgData = snapshot.data?.docs[0].data() as Map<String, dynamic>;
          organization = Organization.fromMap(
              {...orgData, 'id': snapshot.data?.docs[0].id});
          return Scaffold(
            body: ListView(
              children: [
                const SizedBox(height: 50),
                // Profile picture
                Center(
                  child: Container(
                    height: 150,
                    width: 150,
                    decoration: BoxDecoration(
                      color: Colors.grey[100],
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.account_circle,
                      size: 130,
                      color: Colors.grey,
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                // Organization name
                Text(
                  organization.name,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 30.0,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 50),

                // User details
                const Padding(
                  padding: EdgeInsets.only(left: 25.0),
                  child: Text(
                    "Profile",
                    style: TextStyle(
                      fontSize: 20.0,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),

                const SizedBox(height: 10),

                //TODO: replace with user details when backend is done
                FutureBuilder(
                  future: context
                      .read<UserProvider>()
                      .fetchUserById(organization.owner),
                  builder: (BuildContext context,
                      AsyncSnapshot<DocumentSnapshot> snapshot) {
                    if (!snapshot.hasData) {
                      return const Center(
                        child: CircularProgressIndicator(),
                      );
                    } else {
                      // Access the user data
                      final userData = snapshot.data!.data();
                      // Ensure the user data includes a 'firstName' field
                      if (userData == null ||
                          !(userData as Map<String, dynamic>)
                              .containsKey('firstName')) {
                        return Text('User not found');
                      }

                      // Create the user object
                      final AppUser user = AppUser.fromJson(
                          Map<String, dynamic>.from(
                              userData as Map<String, dynamic>)
                            ..addAll({'id': snapshot.data!.id}));

                      //TODO: Fix Column Frontend
                      return Column(
                        children: [
                          UserDetails(
                              text: user.userEmail,
                              sectionName:
                                  "Username"), // Static value for username
                          UserDetails(
                              text: user.contactNumber,
                              sectionName:
                                  "Contact Number"), // Static value for contact number
                          UserDetails(
                              text: user.address[0],
                              sectionName:
                                  "Address"), // Static value for address
                        ],
                      );
                    }
                  },
                ),

                // Donation status toggle switch

                const SizedBox(height: 50),

                const Padding(
                  padding: EdgeInsets.only(left: 25.0),
                  child: Text(
                    "Donation Status",
                    style: TextStyle(
                      fontSize: 20.0,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 25.0),
                  child: Row(
                    children: [
                      const Text(
                        "Open for donations:",
                        style: TextStyle(
                          fontSize: 18.0,
                        ),
                      ),
                      const SizedBox(width: 20),
                      Switch(
                        value: organization.isOpen,
                        onChanged: (value) async {
                          organization.isOpen = value;

                          await context
                              .read<OrganizationProvider>()
                              .editOrganization(organization);
                        },
                        activeColor: Colors.green,
                      ),
                    ],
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

import 'package:cmsc_23_project/components/userDeets.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:cmsc_23_project/providers/user_auth_provider.dart';
import 'package:cmsc_23_project/models/user_model.dart';
import 'package:cmsc_23_project/providers/user_provider.dart';
import 'package:provider/provider.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class DonorProfile extends StatelessWidget {
  const DonorProfile({Key? key}) : super(key: key);
  
  @override
  Widget build(BuildContext context) {
    final userProvider = Provider.of<UserProvider>(context);

    return Scaffold(
      body: Consumer<UserAuthProvider>(
        builder: (context, userProvider, _) {
          final currentUser = userProvider.currentUser;

          return FutureBuilder<DocumentSnapshot>(
            future: context
              .watch<UserProvider>()
              .fetchUserInfo(currentUser!.email),
            builder: (context, AsyncSnapshot<DocumentSnapshot> snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return Center(child: CircularProgressIndicator());
              }
              if (snapshot.hasError) {
                return Text('Error: ${snapshot.error}');
              }
              if (!snapshot.hasData || !snapshot.data!.exists) {
                return Text('User not found');
              }

              // Access the user data
              final userData = snapshot.data!.data();
              // Ensure the user data includes a 'firstName' field
              if (userData == null || !(userData as Map<String, dynamic>).containsKey('firstName')) {
                return Text('User not found');
              }

              // Create the user object
              final AppUser user = AppUser.fromJson(Map<String, dynamic>.from(userData as Map<String, dynamic>)
              ..addAll({'id': snapshot.data!.id}));

              return ListView(
                children: [
                  const SizedBox(height: 50),
                  // Profile pic
                  // Container(
                  //   height: 150,
                  //   width: 150,
                  //   decoration: BoxDecoration(
                  //     shape: BoxShape.circle,
                  //     image: DecorationImage(
                  //       image: AssetImage('assets/image7.jpg'), // Profile picture of the user
                  //       fit: BoxFit.cover, // Image fit
                  //     ),
                  //   ),
                  //   clipBehavior: Clip.antiAlias, // Smooth edge
                  // ),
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
                  // User email
                  Text(
                    currentUser?.email ?? "", // Display user email from Firebase if available
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 16.0,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  const SizedBox(height: 50),
                  // User details
                  Padding(
                    padding: const EdgeInsets.only(left: 25.0),
                    child: Text(
                      "My Details",
                      style: const TextStyle(
                        fontSize: 20.0,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  UserDetails(text: user.firstName, sectionName: "FirstName"), // Display user's first name

                  UserDetails(text: user.lastName, sectionName: "LastName"), // Display user's last name

                  UserDetails(array: user.address, sectionName: "Address"), // Display user's address

                  UserDetails(text: user.contactNumber, sectionName: "Contact Number"), // Display user's contact number
                  // Bio
                  // Buttons
                  // User donation status
                  // User affiliated donations
                ],
              );
            },
          );
        },
      ),
    );
  }
}
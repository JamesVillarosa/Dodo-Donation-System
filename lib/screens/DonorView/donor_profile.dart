import 'package:cmsc_23_project/components/userDeets.dart';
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
    final userInfo = Provider.of<UserProvider>(context);
    final userStream = userInfo.users;

    return Scaffold(
      body: Consumer<UserAuthProvider>(
        builder: (context, userProvider, _) {
          final currentUser = userProvider.currentUser;

          return StreamBuilder<QuerySnapshot>(
            stream: userStream,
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
                  child: Text("No User Found"),
                );
              } else {
                final users = snapshot.data!.docs;

                final matchingUser = users.firstWhere(
                  (doc) => doc['userEmail'] == currentUser?.email,
                );

                if (matchingUser != null) {
                  final user = AppUser.fromJson(matchingUser.data() as Map<String, dynamic>);

                  return ListView(
                    children: [
                      const SizedBox(height: 50),
                      // profile pic
                      Container(
                        height: 150,
                        width: 150,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          image: DecorationImage(
                            image: AssetImage('assets/image7.jpg'), // profile picture of the user
                            fit: BoxFit.cover, // image fit
                          ),
                        ),
                        clipBehavior: Clip.antiAlias, // smooth edge
                      ),
                      const SizedBox(height: 20),
                      // user_email
                      Text(
                        currentUser?.email ?? "", // Display user email from Firebase if available
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 16.0,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      const SizedBox(height: 50),
                      //user details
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
                      //bio
                      // buttons
                      // user donation status
                      // user affiliated donations
                    ],
                  );
                } else {
                  // Handle case where matching user is not found
                  return Center(
                    child: Text('User not found'),
                  );
                }
              }
            },
          );
        },
      ),
    );
  }
}
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cmsc_23_project/components/admin/adm_navbar.dart';
import 'package:cmsc_23_project/components/donor_navbar.dart';
import 'package:cmsc_23_project/components/org_navbar.dart';
import 'package:cmsc_23_project/models/user_model.dart';
import 'package:cmsc_23_project/providers/user_auth_provider.dart';
import 'package:cmsc_23_project/providers/user_provider.dart';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:provider/provider.dart';

import '../screens/login.dart';

class HomePage extends StatefulWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    Stream<User?> userStream = context.watch<UserAuthProvider>().uStream;

    return StreamBuilder(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (BuildContext context, AsyncSnapshot<User?> snapshot) {
        debugPrint("${snapshot.data}");
        if (snapshot.hasError) {
          return Center(
            child: Text("Error encountered! ${snapshot.error}"),
          );
        } else if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(
            child: CircularProgressIndicator(),
          );
        } else if (snapshot.data == null) {
          // User is not logged in, redirect to login page
          return const LoginPage();
        } else {
          // User is logged in, show navigation page
          return displayScaffold(context);
        }
      },
    );
  }

  Scaffold displayScaffold(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      //TODO: change body to correct page depending on user type in firestore
      body: FutureBuilder(
        future: context.read<UserProvider>().fetchUserInfo(FirebaseAuth.instance.currentUser!.email!),
        builder: (BuildContext context, AsyncSnapshot<DocumentSnapshot> snapshot) {
          if (!snapshot.hasData) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          } else {
            // Access the user data
              final userData = snapshot.data!.data();
              // Ensure the user data includes a 'firstName' field
              if (userData == null || !(userData as Map<String, dynamic>).containsKey('firstName')) {
                return const Text('User not found');
              }

              // Create the user object
              final AppUser user = AppUser.fromJson(Map<String, dynamic>.from(userData as Map<String, dynamic>)
              ..addAll({'id': snapshot.data!.id}));
              
              if (user.userType == 'donor') {
                return const DonorNavigationPage();
              } else if (user.userType == 'organization') {
                return const OrgNavigationpage();
              } else {
                return const AdminNavigationBar();
              }
          }
        },
      ),
    );
  }
}
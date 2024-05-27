import 'package:cmsc_23_project/components/navbar.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/user_auth_provider.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../screens/login.dart';

class HomePage extends StatefulWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return StreamBuilder( // If user is still not logged in, LoginPage will be shown
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return Center(
            child: Text("Error encountered! ${snapshot.error}"),
          );
        } else if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(
            child: CircularProgressIndicator(),
          );
        } else if (!snapshot.hasData) {
          return const LoginPage();
        }
        // if user is logged in, display the scaffold containing the streambuilder
        return displayScaffold(context);
      },
    );
  }

  Scaffold displayScaffold(BuildContext context) {
    return const Scaffold(
      backgroundColor: Colors.white,
      body: NavigationPage(),
    );
  }
}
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
    Stream<User?> uStream = context.watch<UserAuthProvider>().userStream;

    return StreamBuilder( // If user is still not logged in, LoginPage will be shown
      stream: uStream,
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
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: ListView(
          shrinkWrap: true,
          padding: const EdgeInsets.only(left: 40.0, right: 40.0),
          children: <Widget>[
            const Text(
              "Welcome",
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 25),
            ),
            ElevatedButton(
        onPressed: () async {
          context.read<UserAuthProvider>().signOut();
        },
        child: const Text('Logout', style: TextStyle(color: Colors.black)),
        ),
          ],
        ),
      ),
    );
  }
}
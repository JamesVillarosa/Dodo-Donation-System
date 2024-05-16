import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/user_auth_provider.dart';

import '../screens/login.dart';
import '../screens/signup_pages/signup_personal.dart';

class SignupPage extends StatefulWidget {
  const SignupPage({Key? key}) : super(key: key);

  @override
  _SignupPageState createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  @override
  Widget build(BuildContext context) {

    final personalSignup = Padding( // Create a button
      key: const Key('personalButton'),
      padding: const EdgeInsets.symmetric(vertical: 16.0),
      child: ElevatedButton(
        onPressed: () async {
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (context) => const SignupPersonalPage(),
            ),
          );
        },
        child: const Text('Personal', style: TextStyle(color: Colors.black)),
      ),
    );

    final loginButton = Padding( // Create a button
      key: const Key('loginButton'),
      padding: const EdgeInsets.symmetric(vertical: 16.0),
      child: ElevatedButton(
        onPressed: () async {
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (context) => const LoginPage(),
            ),
          );
        },
        child: const Text('Log In', style: TextStyle(color: Colors.black)),
      ),
    );

    return Scaffold( // This will display the buttons
      backgroundColor: Colors.white,
      body: Center(
        child: ListView(
          shrinkWrap: true,
          padding: const EdgeInsets.only(left: 40.0, right: 40.0),
          children: <Widget>[
            const Text(
              "CREATE ACCOUNT",
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 25),
            ),
            personalSignup,
            loginButton,
          ],
        ),
      ),
    );
  }
}
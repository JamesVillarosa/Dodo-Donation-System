import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/user_auth_provider.dart';

import '../screens/signup.dart';


class LoginPage extends StatefulWidget {
  const LoginPage({Key? key}) : super(key: key);

  @override
  _LoginPageState createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();

  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final email = TextFormField(
      key: const Key('emailField'),
      controller: emailController,
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'Please enter your email';
        }
        return null;
      },
      decoration: const InputDecoration(
        hintText: "Email",
      ),
    );

    final password = TextFormField(
      key: const Key('pwField'),
      controller: passwordController,
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'Please enter your password';
        }
        return null;
      },
      obscureText: true,
      decoration: const InputDecoration(
        hintText: 'Password',
      ),
    );

    final loginButton = Padding(
      key: const Key('loginButton'),
      padding: const EdgeInsets.symmetric(vertical: 16.0),
      child: ElevatedButton(
        onPressed: () async {
          if (_formKey.currentState!.validate()) {
            await context.read<UserAuthProvider>().signIn(
              emailController.text.trim(),
              passwordController.text.trim(),
            );
          }
        },
        child: const Text('Log In', style: TextStyle(color: Colors.black)),
      ),
    );

    final googleSignIn = Padding(
      key: const Key('loginButton'),
      padding: const EdgeInsets.symmetric(vertical: 16.0),
      child: ElevatedButton(
        onPressed: () async {
          if (context.mounted) {
              UserCredential? credential = await context.read<UserAuthProvider>().signInWithGoogle();
              //check if user exists in db and has a password.

              //get user details from db

              //link google and email password sign in
              await context.read<UserAuthProvider>().linkGoogleWithEmailPassword(credential?.user, 'jatcv.27@gmail.com', 'password');

              Navigator.of(context).pushNamed('/');
            }
        },
        child: const Text('Sign in with google', style: TextStyle(color: Colors.black)),
      ),
    );

    final signupButton = Padding(
      key: const Key('signUpButton'),
      padding: const EdgeInsets.symmetric(vertical: 16.0),
      child: ElevatedButton(
        onPressed: () async {
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (context) => const SignupPage(),
            ),
          );
        },
        child: const Text('Sign up', style: TextStyle(color: Colors.black)),
      ),
    );

    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Form(
          key: _formKey,
          child: ListView(
            shrinkWrap: true,
            padding: const EdgeInsets.only(left: 40.0, right: 40.0),
            children: <Widget>[
              const Text(
                "Login",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 25),
              ),
              email,
              password,
              loginButton,
              googleSignIn,
              signupButton
              // ElevatedButton(
              //   onPressed: () async {
              //     if (context.mounted) {
              //       await context.read<AuthProvider>().signOut();
              //     }
              //   },
              //   child: const Text('Sign out'),
              // ),
            ],
          ),
        ),
      ),
    );
  }
}
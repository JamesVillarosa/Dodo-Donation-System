import 'package:cmsc_23_project/components/buttons.dart';
import 'package:cmsc_23_project/components/input_form_field.dart';
import 'package:cmsc_23_project/models/user_model.dart';
import 'package:cmsc_23_project/providers/user_provider.dart';
import 'package:cmsc_23_project/screens/homepage.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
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

  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final email = CustomTextFormField(
      key: const Key('emailField'),
      controller: _emailController,
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'Please enter your email';
        }
        return null;
      },
      labelText: "Email",
    );

    final password = CustomTextFormField(
      key: const Key('passwordField'),
      controller: _passwordController,
      obscureText: true,
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'Please enter your password';
        }
        return null;
      },
      labelText: "Password",
    );

    final loginButton = CustomButton(
      onTap: () async {
        if (_formKey.currentState!.validate()) {
          await context.read<UserAuthProvider>().signIn(
                _emailController.text.trim(),
                _passwordController.text.trim(),
              );
        }
      },
      text: "LOG IN",
    );

    final loginDivider = Row(
      children: [
        Expanded(
          child: Container(
            margin: const EdgeInsets.symmetric(horizontal: 5),
            height: 0.5,
            color: const Color(0xFFA9A9A9),
          ),
        ),
        const Text(
          "or log in with",
          style: TextStyle(
            color: Color(0xFFA9A9A9),
            fontSize: 15,
            fontWeight: FontWeight.w400,
          ),
        ),
        Expanded(
          child: Container(
            margin: const EdgeInsets.symmetric(horizontal: 5),
            height: 0.5,
            color: const Color(0xFFA9A9A9),
          ),
        ),
      ],
    );

    final googleSignIn = Padding(
      key: const Key('loginButton'),
      padding: const EdgeInsets.symmetric(vertical: 16.0),
      child: ElevatedButton(
        onPressed: () async {
          UserCredential? credential = await context.read<UserAuthProvider>().signInWithGoogle();
          final existingUser = await context.read<UserProvider>().fetchUserById(credential!.user!.uid);
          if (!existingUser.exists) {
            final googleUserData = credential!.user!.providerData[0];
            final name = googleUserData.displayName!.split(' ');
            final user = AppUser(
                firstName: name.first,
                lastName: name.last,
                address: ['', ''],
                contactNumber: googleUserData.phoneNumber!,
                city: '',
                province: '',
                zipCode: '',
                userEmail: googleUserData.email!,
                userPassword: '',
                userType: 'donor');
            context.read<UserProvider>().addUser(user);
            return;
          }

          final userData = existingUser.data() as Map<String, dynamic>;
          final user = AppUser.fromJson(userData);
          debugPrint("THIS IS THE CURRENT USER: ${user.toJson()}");

          final passwordCredential = EmailAuthProvider.credential(email: user.userEmail, password: user.userPassword);
          await FirebaseAuth.instance.currentUser!.linkWithCredential(passwordCredential);
        },
        style: ElevatedButton.styleFrom(
          // styling the button
          shape: const CircleBorder(),
          padding: const EdgeInsets.all(20),
          backgroundColor: Colors.white, // Button color
          foregroundColor: Colors.cyan, // Splash color
        ),
        child: Container(
          height: 24,
          padding: const EdgeInsets.all(0),
          child: Image.asset('assets/google-icon.png', fit: BoxFit.cover),
        ),
      ),
    );

    final signupButton = Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Text("Don't have an account yet? "),
        InkWell(
          onTap: () async {
            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (context) => const SignupPage(),
              ),
            );
          },
          child: const Text(
            'Sign Up',
            style: TextStyle(color: Color(0xFF23BE61), fontWeight: FontWeight.bold),
          ),
        )
      ],
    );

    return Scaffold(
      backgroundColor: const Color(0xFF23BE61),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          Expanded(
            flex: 1,
            child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: MediaQuery.of(context).size.width * 0.075,
                  vertical: MediaQuery.of(context).size.height * 0.05,
                ),
                child: const Flexible(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        "LOGIN",
                        style: TextStyle(
                          color: Colors.white, // Set the text color to contrast with the background color
                          fontSize: 40,
                          fontWeight: FontWeight.bold, // Apply bold font weight
                        ),
                      ),
                    ],
                  ),
                )),
          ),
          Expanded(
            flex: 2,
            child: ClipRRect(
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(20.0), // Make top-left corner rounded
                topRight: Radius.circular(20.0), // Make top-right corner rounded
              ),
              child: Container(
                color: Colors.white,
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: MediaQuery.of(context).size.width * 0.075,
                    vertical: MediaQuery.of(context).size.height * 0.05,
                  ),
                  child: Column(
                    children: [
                      Expanded(
                        child: Form(
                          key: _formKey,
                          child: ListView(
                            shrinkWrap: true,
                            children: <Widget>[
                              email,
                              const SizedBox(
                                height: 10,
                              ),
                              password,
                              const SizedBox(
                                height: 10,
                              ),
                              loginButton,
                              const SizedBox(
                                height: 20,
                              ),
                              loginDivider,
                              googleSignIn,
                            ],
                          ),
                        ),
                      ),
                      signupButton,
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

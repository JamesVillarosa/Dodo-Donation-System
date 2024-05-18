import 'package:cmsc_23_project/screens/login.dart';
import 'package:cmsc_23_project/screens/signup/signup_organization.dart';
import 'package:flutter/material.dart';
import 'signup/signup_personal.dart';

class SignupPage extends StatefulWidget {
  const SignupPage({Key? key}) : super(key: key);

  @override
  _SignupPageState createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  @override
  Widget build(BuildContext context) {
    final personalSignup = SizedBox(
      height: 180,
      width: 180,
      child: GestureDetector(
        onTap: () async {
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (context) => const SignupPersonalPage(),
            ),
          );
        },
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 15),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withOpacity(0.18),
                spreadRadius: 3,
                blurRadius: 7,
                offset: const Offset(0, 3),
              )
            ],
          ),
          child: const Padding(
            padding: EdgeInsets.fromLTRB(10, 10, 10, 10),
            child: Center(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.person,
                    color: Color(0xFF44CD7B),
                    size: 50,
                  ),
                  Text(
                    "Personal",
                    style: TextStyle(
                      color: Color(0xFF44CD7B),
                      fontWeight: FontWeight.w500,
                      fontSize: 18,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );

    final organizationSignup = SizedBox(
      height: 180,
      width: 180,
      child: GestureDetector(
        onTap: () async {
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (context) => const SignupOrganizationPage(),
            ),
          );
        },
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 15),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withOpacity(0.18),
                spreadRadius: 3,
                blurRadius: 7,
                offset: const Offset(0, 3),
              )
            ],
          ),
          child: const Padding(
            padding: EdgeInsets.fromLTRB(10, 10, 10, 10),
            child: Center(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.groups,
                    color: Color(0xFF44CD7B),
                    size: 50,
                  ),
                  Text(
                    "Organization",
                    style: TextStyle(
                      color: Color(0xFF44CD7B),
                      fontWeight: FontWeight.w500,
                      fontSize: 18,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );

    final typeDivider = Container(
      width: 180,
      margin: const EdgeInsets.symmetric(vertical: 15),
      child: Row(
        children: [
          Expanded(
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 5),
              height: 0.5,
              color: const Color(0xFFA9A9A9),
            ),
          ),
          const Text(
            "or",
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
      ),
    );

    final signInButton = Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Text("Already have an account? "),
        InkWell(
          onTap: () async {
            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (context) => const LoginPage(),
              ),
            );
          },
          child: const Text(
            'Sign In',
            style: TextStyle(
                color: Color(0xFF44CD7B), fontWeight: FontWeight.bold),
          ),
        )
      ],
    );

    return Scaffold(
      backgroundColor: const Color(0xFF44CD7B),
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
                      "CREATE \nACCOUNT",
                      style: TextStyle(
                        color: Colors
                            .white, // Set the text color to contrast with the background color
                        fontSize: 40,
                        fontWeight: FontWeight.bold, // Apply bold font weight
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          Expanded(
            flex: 2,
            child: ClipRRect(
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(20.0), // Make top-left corner rounded
                topRight:
                    Radius.circular(20.0), // Make top-right corner rounded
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
                        child: Column(
                          children: [
                            personalSignup,
                            typeDivider,
                            organizationSignup
                          ],
                        ),
                      ),
                      signInButton,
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

import 'package:cmsc_23_project/components/buttons.dart';
import 'package:cmsc_23_project/screens/homepage.dart';
import 'package:cmsc_23_project/screens/login.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class SignUpEndPage extends StatefulWidget {
  final String accountType;
  const SignUpEndPage({Key? key, required this.accountType}) : super(key: key);

  @override
  _SignUpEndPageState createState() => _SignUpEndPageState();
}

class _SignUpEndPageState extends State<SignUpEndPage> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final homeButton = CustomButton(
      onTap: () async {
        Navigator.of(context).push(
          MaterialPageRoute(
            builder: widget.accountType == "Personal"
                ? (context) => const HomePage()
                : (context) => const LoginPage(),
          ),
        );
      },
      text: 'HOME',
      color: Colors.white,
      textColor: const Color(0xFF44CD7B),
    );

    return Scaffold(
        backgroundColor: const Color(0xFF44CD7B),
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: <Widget>[
              Expanded(
                flex: 1,
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: MediaQuery.of(context).size.width * 0.075,
                    vertical: MediaQuery.of(context).size.height * 0.05,
                  ),
                  child: Flexible(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: widget.accountType == "Personal"
                          ? const [
                              Icon(
                                Icons.check_circle,
                                color: Colors.white,
                                size: 75,
                              ),
                              Text(
                                "SUCCESS",
                                style: TextStyle(
                                  color: Colors
                                      .white, // Set the text color to contrast with the background color
                                  fontSize: 40,
                                  fontWeight:
                                      FontWeight.bold, // Apply bold font weight
                                ),
                              ),
                              Text(
                                textAlign: TextAlign.center,
                                "Your account was successfully created.\nWelcome to <AppName>!",
                                style: TextStyle(
                                  color: Colors
                                      .white, // Set the text color to contrast with the background color
                                  fontSize: 15,
                                  fontWeight: FontWeight
                                      .normal, // Apply bold font weight
                                ),
                              ),
                            ]
                          : const [
                              Icon(
                                Icons.access_time_rounded,
                                color: Colors.white,
                                size: 75,
                              ),
                              Text(
                                "PENDING",
                                style: TextStyle(
                                  color: Colors
                                      .white, // Set the text color to contrast with the background color
                                  fontSize: 40,
                                  fontWeight:
                                      FontWeight.bold, // Apply bold font weight
                                ),
                              ),
                              Text(
                                textAlign: TextAlign.center,
                                "Your account is being processed.\nYou'll be notified once it has been approved.",
                                style: TextStyle(
                                  color: Colors
                                      .white, // Set the text color to contrast with the background color
                                  fontSize: 15,
                                  fontWeight: FontWeight
                                      .normal, // Apply bold font weight
                                ),
                              ),
                            ],
                    ),
                  ),
                ),
              ),
              homeButton
            ],
          ),
        ));
  }
}

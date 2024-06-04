import 'package:cmsc_23_project/components/back_arrow.dart';
import 'package:cmsc_23_project/components/buttons.dart';
import 'package:cmsc_23_project/components/input_form_field.dart';
import 'package:cmsc_23_project/components/section_title.dart';
import 'package:cmsc_23_project/screens/signup.dart';
import 'package:cmsc_23_project/screens/signup/signup_end.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/user_auth_provider.dart';
import '../../providers/user_provider.dart';
import '../../models/user_model.dart';
import 'package:firebase_messaging/firebase_messaging.dart';

import 'package:email_validator/email_validator.dart';

class SignupPersonalPage extends StatefulWidget {
  const SignupPersonalPage({Key? key}) : super(key: key);

  @override
  _SignupPersonalPageState createState() => _SignupPersonalPageState();
}

class _SignupPersonalPageState extends State<SignupPersonalPage> {
  final _formKey = GlobalKey<FormState>();
  final _scrollController = ScrollController();
  int _currentStep = 1;

  // Define controllers for each step
  final TextEditingController _firstNameController = TextEditingController();
  final TextEditingController _lastNameController = TextEditingController();
  final TextEditingController _contactController = TextEditingController();
  final TextEditingController _firstAddressController = TextEditingController();
  final TextEditingController _secondAddressController =
      TextEditingController();
  final TextEditingController _cityController = TextEditingController();
  final TextEditingController _provinceController = TextEditingController();
  final TextEditingController _zipCodeController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPassController = TextEditingController();

  // move to the next step
  void _nextStep() {
    if (_formKey.currentState!.validate()) {
      setState(() {
        _currentStep++;
      });
      _scrollController.animateTo(
        0,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  // go back to the previous step
  void _prevStep() {
    setState(() {
      _currentStep--;
    });
    _scrollController.animateTo(
      0,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    const personalInfoHeader = SectionTitle(
        title: "Personal Information",
        description: "Enter your full name and valid contact number");

    const addressHeader = SectionTitle(
        title: "Address Information", description: "Provide your full adress");

    const accountCredHeader = SectionTitle(
        title: "Account Credential",
        description:
            "Provide a valid email and a strong password that will be used to access the account");

    final firstName = CustomTextFormField(
      key: const Key('fnameField'),
      controller: _firstNameController,
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'Please enter your first name';
        }
        return null;
      },
      labelText: "First name",
    );

    final lastName = CustomTextFormField(
      controller: _lastNameController,
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'Please enter your last name';
        }
        return null;
      },
      labelText: "Last name",
    );

    final contact = CustomTextFormField(
        controller: _contactController,
        validator: (value) {
          if (value == null || value.isEmpty) {
            return 'Please enter your contact number';
          }
          return null;
        },
        labelText: "Contact",
        hintText: "+63");

    final firstAddress = CustomTextFormField(
      controller: _firstAddressController,
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'Please enter your address';
        }
        return null;
      },
      labelText: "Address Line 1",
      hintText: "House No./Name & Street Name",
    );

    final secondAddress = CustomTextFormField(
      controller: _secondAddressController,
      validator: (value) {
        return null;
      },
      labelText: "Address Line 2",
      hintText: "Additional address information",
    );

    final city = CustomTextFormField(
      key: const Key('cityField'),
      controller: _cityController,
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'Please enter your city';
        }
        return null;
      },
      labelText: "City",
    );

    final province = CustomTextFormField(
      key: const Key('provinceField'),
      controller: _provinceController,
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'Please enter your province';
        }
        return null;
      },
      labelText: "Province",
    );

    final zipCode = CustomTextFormField(
      key: const Key('zipCodeField'),
      controller: _zipCodeController,
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'Please enter your zipcode';
        }
        return null;
      },
      labelText: "Zip Code",
    );

    final email = CustomTextFormField(
      key: const Key('emailField'),
      controller: _emailController,
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'Please enter your email';
        }
        if (!EmailValidator.validate(value)) {
          return 'Please enter a valid email address';
        }
        return null;
      },
      labelText: "Email",
    );

    final password = CustomTextFormField(
      key: const Key('pwField'),
      controller: _passwordController,
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'Please enter your password';
        }
        if (value.length < 8) {
          return 'Password must be at least 8 characters';
        }
        return null;
      },
      obscureText: true,
      labelText: "Password",
    );

    final confirmPassword = CustomTextFormField(
      key: const Key('confirmPassField'),
      controller: _confirmPassController,
      obscureText: true,
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'Please confirm your password';
        } else if (value != _passwordController.text) {
          return 'Password does not match';
        }
        return null;
      },
      labelText: "Confirm Password",
    );

    final nextButton = CustomButton(
      onTap: _nextStep,
      text: 'NEXT',
    );

    final backButton = CustomButton(
      onTap: _prevStep,
      text: 'PREVIOUS',
    );

    final createAccount = CustomButton(
        onTap: () async {
          if (_formKey.currentState!.validate()) {
            _formKey.currentState?.save();

            final credential = await context
                .read<UserAuthProvider>()
                .signUp(_emailController.text, _passwordController.text);

            final String? token = await FirebaseMessaging.instance.getToken();
            if (token == null) return false;

            AppUser temp = AppUser(
              firstName: _firstNameController.text,
              lastName: _lastNameController.text,
              address: [_firstAddressController.text, _secondAddressController.text], 
              contactNumber: _contactController.text,
              city: _cityController.text,
              province: _provinceController.text,
              zipCode: _zipCodeController.text,
              userEmail: _emailController.text,
              userPassword: _passwordController.text,
              userType: 'donor',
              id: credential!.user!.uid,
              token: token
            );

            var userProvider = context.read<UserProvider>(); // Reads all the functions in the provider
            userProvider.addUser(temp);

            if (context.mounted) {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (context) => const SignUpEndPage(
                    accountType: "Personal",
                  )),
              );
            }
          }
        },
        text: 'CREATE ACCOUNT');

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
              child: const Column(
                mainAxisAlignment: MainAxisAlignment.end,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  BackArrow(pageToNavigate: SignupPage()),
                  Flexible(
                    child: Text(
                      "PERSONAL\nACCOUNT",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 40,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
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
                  child: Form(
                    key: _formKey,
                    child: ListView(
                      controller: _scrollController,
                      shrinkWrap: true,
                      children: <Widget>[
                        if (_currentStep == 1) ...[
                          personalInfoHeader,
                          firstName,
                          lastName,
                          contact,
                        ],
                        if (_currentStep == 2) ...[
                          addressHeader,
                          firstAddress,
                          secondAddress,
                          city,
                          province,
                          zipCode,
                        ],
                        if (_currentStep == 3) ...[
                          accountCredHeader,
                          email,
                          password,
                          confirmPassword,
                        ],
                        const SizedBox(height: 10),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: <Widget>[
                            if (_currentStep > 1) backButton,
                            if (_currentStep < 3 && _currentStep != 3) ...[
                              const SizedBox(
                                  width: 10), // Add a SizedBox for spacing
                              nextButton
                            ],
                            if (_currentStep == 3) createAccount
                          ],
                        ),
                      ],
                    ),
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

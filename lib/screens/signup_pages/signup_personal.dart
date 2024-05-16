import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/user_auth_provider.dart';

import 'package:email_validator/email_validator.dart';

class SignupPersonalPage extends StatefulWidget {
  const SignupPersonalPage({Key? key}) : super(key: key);

  @override
  _SignupPersonalPageState createState() => _SignupPersonalPageState();
}

class _SignupPersonalPageState extends State<SignupPersonalPage> {
  final _formKey = GlobalKey<FormState>();

  TextEditingController firstNameController = TextEditingController();
  TextEditingController lastNameController = TextEditingController();
  TextEditingController contactController = TextEditingController();
  TextEditingController firstAddressController = TextEditingController();
  TextEditingController secondAddressController = TextEditingController();
  TextEditingController cityController = TextEditingController();
  TextEditingController provinceController = TextEditingController();
  TextEditingController zipCodeController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController confirmPassController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final firstName = TextFormField(
      key: const Key('fnameField'),
      controller: firstNameController,
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'Please enter your first name';
        }
        return null;
      },
      decoration: const InputDecoration(
        labelText: "FIRST NAME",
      ),
    );

    final lastName = TextFormField(
      key: const Key('lnameField'),
      controller: lastNameController,
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'Please enter your last name';
        }
        return null;
      },
      decoration: const InputDecoration(
        labelText: "LAST NAME",
      ),
    );

    final contact = TextFormField(
      key: const Key('contactField'),
      controller: contactController,
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'Please enter your contact number';
        }
        return null;
      },
      decoration: const InputDecoration(
        hintText: "+63",
        labelText: "CONTACT",
      ),
    );

    final firstAddress = TextFormField(
      key: const Key('firstAddressField'),
      controller: firstAddressController,
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'Please enter your address';
        }
        return null;
      },
      decoration: const InputDecoration(
        hintText: "HOUSE NUMBER/NAME & STREET NAME",
        labelText: "ADDRESS LINE 1",
      ),
    );

    final secondAddress = TextFormField(
      key: const Key('secondAddressField'),
      controller: secondAddressController,
      decoration: const InputDecoration(
        hintText: "ADDITIONAL ADDRESS INFORMATION",
        labelText: "ADDRESS LINE 2",
      ),
    );

    final city = TextFormField(
      key: const Key('cityField'),
      controller: cityController,
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'Please enter your city';
        }
        return null;
      },
      decoration: const InputDecoration(
        labelText: "CITY",
      ),
    );

    final province = TextFormField(
      key: const Key('provinceField'),
      controller: provinceController,
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'Please enter your province';
        }
        return null;
      },
      decoration: const InputDecoration(
        labelText: "PROVINCE",
      ),
    );

    final zipCode = TextFormField(
      key: const Key('zipCodeField'),
      controller: zipCodeController,
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'Please enter your zipcode';
        }
        return null;
      },
      decoration: const InputDecoration(
        labelText: "ZIP CODE",
      ),
    );

    final email = TextFormField(
      key: const Key('emailField'),
      controller: emailController,
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'Please enter your email';
        }
        if (!EmailValidator.validate(value)) {
          return 'Please enter a valid email address';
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
        if (value.length < 8) {
          return 'Password must be at least 8 characters';
        }
        return null;
      },
      obscureText: true,
      decoration: const InputDecoration(
        hintText: 'MUST BE AT LEAST 8 CHARACTERS LONG',
        labelText: "PASSWORD",
      ),
    );

    final confirmPassword = TextFormField(
      key: const Key('confirmPassField'),
      controller: confirmPassController,
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'Please confirm your password';
        }
        return null;
      },
      decoration: const InputDecoration(
        labelText: "CONFIRM PASSWORD",
      ),
    );

    final createAccount = Padding(
      key: const Key('createAccButton'),
      padding: const EdgeInsets.symmetric(vertical: 16.0),
      child: ElevatedButton(
        onPressed: () async {
          if (_formKey.currentState!.validate()) {
            await context
              .read<UserAuthProvider>()
              .signUp(emailController.text, passwordController.text);

            if (context.mounted) Navigator.pop(context);
          }
        },
        child: const Text('CREATE ACCOUNT', style: TextStyle(color: Colors.black)),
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
                "PERSONAL ACCOUNT",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 25),
              ),
              // firstName,
              // lastName,
              // contact,
              // firstAddress,
              // secondAddress,
              // city,
              // province,
              // zipCode,
              email,
              password,
              // confirmPassword,
              createAccount,
            ],
          ),
        ),
      ),
    );
  }
}
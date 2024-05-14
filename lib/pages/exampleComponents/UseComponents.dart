import "package:cmsc_23_project/components/buttons.dart";
import "package:cmsc_23_project/components/formField.dart";
import "package:cmsc_23_project/components/navbar.dart";
import "package:flutter/material.dart";


class ExampleComponents extends StatefulWidget{
  const ExampleComponents({super.key});

  @override
  _ExampleComponentsState createState() => _ExampleComponentsState();
  
}

class _ExampleComponentsState extends State<ExampleComponents>{
   // text editing controller
  final usernameController = TextEditingController();
  final passwordController = TextEditingController();


  Widget build(BuildContext context){
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [

          CustomFormField(
            controller: usernameController,
            hintText: 'Username', // what would we want the user to typed in
            obscureText: false,
          ),

          const SizedBox(height: 20),

          CustomButton(
            onTap: () {
              // Handle button tap
            },
            text: 'Put what is the use of button here',
          ),
        ],
      ),
    );
  }
}
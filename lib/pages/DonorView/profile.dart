import 'package:cmsc_23_project/components/userDeets.dart';
import 'package:flutter/material.dart';

class DonorProfile extends StatefulWidget {
  const DonorProfile({super.key});

  @override
  State<DonorProfile> createState() => _DonorProfileState();
}

class _DonorProfileState extends State<DonorProfile> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView(
        children: [

          const SizedBox(height: 50),
          // profile pic
          Container(
            height: 150,
            width: 150,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              image: DecorationImage(
                image: AssetImage('assets/image7.jpg'), // profile picture of the user
                fit: BoxFit.cover, // image fit
              ),
            ),
            clipBehavior: Clip.antiAlias, // smooth edge
          ),

          const SizedBox(height: 20),

          // user_email
          const Text(
            "usermail.up.edu.ph", // user email from firebase
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 16.0,
              fontWeight: FontWeight.w400
            ),
          ),


          const SizedBox(height: 50),

        

        //user details
          
          const Padding(
            padding: EdgeInsets.only(left: 25.0),
            child: Text(
              "My Details", 
              style: TextStyle(
                fontSize: 20.0,
                fontWeight: FontWeight.bold
              ),
            ),
          ),

          const SizedBox(height: 10),

          const UserDetails(text: "Aldrin Joseph", sectionName: "FirstName"), // change appropriate value to the static value

          const UserDetails(text: "Hao", sectionName: "LastName"), // change appropriate value to the static value

          const UserDetails(text: "UPLB Campus", sectionName: "Address"), // change appropriate value to the static value

          const UserDetails(text: "09458965236", sectionName: "Contact Number"), // change appropriate value to the static value


          //bio

          // buttons
            // user donation status
            // user affiliated donations
        ],
      ),
    );
  }
}
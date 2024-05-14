import 'package:cmsc_23_project/pages/DonorView/donationForm.dart';
import 'package:cmsc_23_project/pages/DonorView/homepage/donationDrives.dart';
import 'package:flutter/material.dart';

class DonorDonate extends StatefulWidget {
  const DonorDonate({super.key});

  @override
  State<DonorDonate> createState() => _DonorDonateState();
}

class _DonorDonateState extends State<DonorDonate> {
  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: Color(0xFF23BE61),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 100),
      
            Padding(
              padding: EdgeInsets.fromLTRB(25, 0, 0, 0),

              //backend needed here
              //display the name of the user
              child: Text(
                  'Hi, User!',
                  style: TextStyle(
                    color: Color(0xFFFFFFFF),
                    fontWeight: FontWeight.bold,
                    fontSize: 50,
                  ),
              ),
            ),  
            Padding(
              padding: EdgeInsets.fromLTRB(25, 0, 25, 0),
              child: Text(
                'Welcome to the App Name!',
                style: TextStyle(
                  color: Color(0xFFFFFFFF),
                  fontStyle: FontStyle.italic,
                ),
              ),
            ),
      
            SizedBox(height: 30),
      
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 25.0),
              child: Row(
                children: [
                  SizedBox(width: 5),
                  Text(
                    'Shortcuts',
                    style: TextStyle(
                      color: Color(0xFF3D3B40),
                      fontWeight: FontWeight.bold
                    ),
                  ),

                  SizedBox(width: 200),

                  Text(
                    'See all',
                    style: TextStyle(
                      color: Color(0xFF3D3B40),
                      fontWeight: FontWeight.bold
                    ),
                  ),

                  Icon(
                    Icons.navigate_next,
                  ),
                ],
              ),
            ),
      

            //donation forms
            DonationForm() // driveList.dart

          ],
        ),
      ),
    );
  }
}

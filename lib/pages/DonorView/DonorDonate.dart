import 'package:cmsc_23_project/components/backArrow.dart';
import 'package:cmsc_23_project/components/navbar.dart';
import 'package:cmsc_23_project/pages/DonorView/donationForm.dart';
import 'package:cmsc_23_project/pages/DonorView/homepage/DonorHomepage.dart';
import 'package:cmsc_23_project/pages/DonorView/homepage/donationDrives.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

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
            SizedBox(height: 80),

            BackArrow(pageToNavigate: NavigationPage()),


            SizedBox(height: 20),
            
      
            Padding(
              padding: EdgeInsets.fromLTRB(25, 0, 0, 0),

              //backend needed here
              //display the name of the user
              child: Text(
                  'Donation Drive Name',
                  style: TextStyle(
                    color: Color(0xFFFFFFFF),
                    fontWeight: FontWeight.bold,
                    fontSize: 30,
                  ),
              ),
            ),  


            Padding(
              padding: EdgeInsets.fromLTRB(25, 0, 25, 0),
              child: Text(
                'donation drive description',
                style: TextStyle(
                  color: Color(0xFFFFFFFF),
                  fontStyle: FontStyle.italic,
                ),
              ),
            ),
      
            SizedBox(height: 30),
      

            //donation forms
            DonationForm() // driveList.dart

          ],
        ),
      ),
    );
  }
}

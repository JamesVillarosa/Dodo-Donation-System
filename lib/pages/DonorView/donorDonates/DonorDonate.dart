import 'package:cmsc_23_project/components/backArrow.dart';
import 'package:cmsc_23_project/components/navbar.dart';
import 'package:cmsc_23_project/pages/DonorView/donorDonates/addressForm.dart';
import 'package:cmsc_23_project/pages/DonorView/donorDonates/dateTime.dart';
import 'package:cmsc_23_project/pages/DonorView/donorDonates/donationForm.dart';
import 'package:cmsc_23_project/pages/DonorView/donorDonates/qrPage.dart';
import 'package:flutter/material.dart';

class DonorDonate extends StatefulWidget {
  const DonorDonate({super.key});

  @override
  State<DonorDonate> createState() => _DonorDonateState();
}

class _DonorDonateState extends State<DonorDonate> {
  //form == dontionForm
  String _currentView = 'form'; // //current view is always at the form

  void _navigateTo(String view) {
    setState(() {
      _currentView = view;    // sett the current view
    });
  }

  Widget _getCurrentView() {
    switch (_currentView) {
      case 'dateAndTime':
        return const DateAndTime();
      case 'pickUp':   
        return FormAddress(onNext: _navigateTo);     // if user chooses pick-up, this should appear when next is clicked
      case 'dropOff':
        return const SaveQRPage(); // otherwise this directed to qr code
      case 'form':    // form == donationForm (items to donate etc.)
      default:
        return DonationForm(onNext: _navigateTo);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF23BE61),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 80),

            const BackArrow(pageToNavigate: NavigationPage()),

            const SizedBox(height: 20),

            const Padding(
              padding: EdgeInsets.fromLTRB(25, 0, 0, 0),
              //backend needed here
              //display the donation drive name selected by user
              child: Text(
                'Donation Drive Name',
                style: TextStyle(
                  color: Color(0xFFFFFFFF),
                  fontWeight: FontWeight.bold,
                  fontSize: 40,
                ),
              ),
            ),

            const Padding(
              padding: EdgeInsets.fromLTRB(25, 0, 25, 0),
              child: Text(
                'donation drive description',
                style: TextStyle(
                  color: Color(0xFFFFFFFF),
                  fontStyle: FontStyle.italic,
                  fontSize: 15,
                ),
              ),
            ),


            // render in the UI what is the current view of the user
            const SizedBox(height: 30),
            SizedBox(
              height: MediaQuery.of(context).size.height - 300, // Adjust the height as needed
              child: _getCurrentView(),
            ),

          ],
        ),
      ),
    );
  }
}

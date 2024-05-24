import 'package:cmsc_23_project/components/buttons.dart';
import 'package:cmsc_23_project/screens/DonorView/homepage/DonorHomepage.dart';
import 'package:flutter/material.dart';


class DonationSuccess extends StatefulWidget {
  const DonationSuccess({super.key});

  @override
  State<DonationSuccess> createState() => _DonationSuccessState();
}

class _DonationSuccessState extends State<DonationSuccess> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF23BE61),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.card_giftcard,
                size: 100.0,
                color: Colors.white,
              ),
              const SizedBox(height: 20),
              const Text(
                'SUCCESS',
                style: TextStyle(
                  fontSize: 40.0,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              
              const SizedBox(height: 10),

              const Text(
                'Your donation has been recorded.\nYour support makes a huge impact.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 16.0,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 30),


              CustomButton(
                onTap: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => const DonorHome()),
                  );
                },
                text: "BACK TO HOME",
                color: Colors.white, // Make the button white
                textColor: const Color(0xFF23BE61), // Make the text green
              ),


            ],
          ),
        ),
      ),
    );
  }
}

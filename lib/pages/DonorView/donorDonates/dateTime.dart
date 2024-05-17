import 'package:cmsc_23_project/components/buttons.dart';
import 'package:cmsc_23_project/pages/DonorView/donorDonates/DonorDonate.dart';
import 'package:cmsc_23_project/pages/DonorView/donorDonates/donationSuccess.dart';
import 'package:flutter/material.dart';

class DateAndTime extends StatefulWidget {
  const DateAndTime({super.key});

  @override
  State<DateAndTime> createState() => _DateAndTimeState();
}

class _DateAndTimeState extends State<DateAndTime> {
  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: const BorderRadius.only(
        topLeft: Radius.circular(30.0),
        topRight: Radius.circular(30.0),
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          return Container(
            width: 900,
            height: 1000,
            color: Colors.white,// Fill available height
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const SizedBox(height: 5),

                    const Text(
                      'Date and Time*',
                      style: TextStyle(
                        fontSize: 20.0,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(width: 5),

                    
                    const Text(
                      'select date and time of pick-up/drop-off',
                      style: TextStyle(
                        color: Color(0xFF3D3B40),
                        fontSize: 12,
                        fontWeight: FontWeight.normal,
                        fontStyle: FontStyle.italic,
                      ),
                    ),

                    const SizedBox(height: 15),


                    CustomButton(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => const DonationSuccess()),
                        );
                      },
                      text: "DONATE"
                    ),
                    
                    const SizedBox(height: 200),
                
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
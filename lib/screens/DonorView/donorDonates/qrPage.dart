import 'package:cmsc_23_project/components/buttons.dart';
import 'package:cmsc_23_project/screens/DonorView/donorDonates/donationSuccess.dart';
import 'package:cmsc_23_project/screens/DonorView/homepage/DonorHomepage.dart';
import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';

class SaveQRPage extends StatefulWidget {
  const SaveQRPage({super.key});

  @override
  State<SaveQRPage> createState() => _SaveQRPageState();
}

class _SaveQRPageState extends State<SaveQRPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF23BE61),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              QrImageView(
                data: "Your QR data here", // Replace with your QR data
                version: QrVersions.auto,
                size: 200.0,
              ),
              const SizedBox(height: 20),
              CustomButton(
                onTap: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => const DonationSuccess()),
                  );
                },
                text: "Save QR Code",
                color: Colors.white, // Make the button white
                textColor: const Color(0xFF23BE61), // Make the text green
              ),
              const SizedBox(height: 20),
              const Text(
                'This QR code will be scanned by the organization to update the status of your donation.',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.white),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

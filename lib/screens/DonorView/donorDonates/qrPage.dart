import 'package:cmsc_23_project/components/buttons.dart';
import 'package:cmsc_23_project/models/donation_model.dart';
import 'package:cmsc_23_project/screens/DonorView/donorDonates/donationSuccess.dart';
import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:cmsc_23_project/providers/user_auth_provider.dart';
import 'package:provider/provider.dart';

class SaveQRPage extends StatefulWidget {
  final String donationId;
  const SaveQRPage(this.donationId, {super.key});

  @override
  State<SaveQRPage> createState() => _SaveQRPageState();
}

class _SaveQRPageState extends State<SaveQRPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF23BE61),
      body: Consumer<UserAuthProvider>(
        builder: (context, userProvider, _) {
          final currentUser = userProvider.currentUser;
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0),
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  QrImageView(
                    data: widget.donationId, // Use currentUser.uid as QR data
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
                    text: "Done",
                    color: Colors.white, // Make the button white
                    textColor: const Color(0xFF23BE61), // Make the text green
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    'Kindly take a screenshot of this QR code for the organization to scan and update the status of your donation.',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.white),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
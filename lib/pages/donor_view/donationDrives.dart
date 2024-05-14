import 'package:flutter/material.dart';

class DonationDrive extends StatefulWidget {
  const DonationDrive({super.key});

  @override
  State<DonationDrive> createState() => _DonationDriveState();
}

class _DonationDriveState extends State<DonationDrive> {
  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: const BorderRadius.only(
        topLeft: Radius.circular(30.0),
        topRight: Radius.circular(30.0),
      ),
      child: Container(
        color: Colors.white,
        height: MediaQuery.of(context).size.height - 300,
        child: Column(
          children: [
            Container(
              color: Colors.white,
              padding: const EdgeInsets.all(20.0),
              child: const Row(
                children: [
                  SizedBox(width: 5),

                  Text(
                    'Donation Drives',
                    style: TextStyle(
                      fontSize: 25.0,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  SizedBox(width: 90),
                  
                  Text(
                    'Filter',
                    style: TextStyle(
                      color: Color(0xFF3D3B40),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(width: 10),
                  Icon(Icons.filter_list),
                ],
              ),
            ),
            // Add more widgets here if needed
          ],
        ),
      ),
    );
  }
}

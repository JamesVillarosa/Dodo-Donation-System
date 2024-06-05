import 'package:cmsc_23_project/components/back_arrow.dart';
import 'package:cmsc_23_project/screens/DonorView/homepage/affiliated_donations/affiliated-donation-list.dart';
import 'package:flutter/material.dart';

class DonationDriveDetails extends StatefulWidget {
  final String driveName;
  final String driveDescription;
  final List<String> drivePhotos;
  const DonationDriveDetails(this.driveName, this.driveDescription, this.drivePhotos, {super.key});

  @override
  State<DonationDriveDetails> createState() => DonationDriveDetailsState();
}

class DonationDriveDetailsState extends State<DonationDriveDetails> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF23BE61),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 100),

            const BackArrow(pageToNavigate: AffiliatedDrive()),

            const SizedBox(height: 30),

            Padding(
              padding: const EdgeInsets.fromLTRB(35, 0, 20, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start, // Align text to the start (left)
                children: [
                  Text(
                    widget.driveName,
                    style: const TextStyle(
                      color: Color(0xFFFFFFFF),
                      fontWeight: FontWeight.bold,
                      fontSize: 40,
                    ),
                  ),
                  Text(
                    widget.driveDescription,
                    style: const TextStyle(
                      color: Color(0xFFFFFFFF),
                      fontWeight: FontWeight.bold,
                      fontSize: 40,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // Call for donation drive list
            SizedBox(
              height: MediaQuery.of(context).size.height - 300, // Adjust the height as needed
              child: ClipRRect(
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(30.0),
                  topRight: Radius.circular(30.0),
                ),
                child: Scaffold(
                  body: Container(
                    color: Colors.white,
                    child: SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Container(
                            color: Colors.white,
                            padding: const EdgeInsets.only(top: 20.0, left: 20.0, right: 20.0),
                            child: const Row(
                              children: [
                                SizedBox(width: 5),
                                Text(
                                  'Photos',
                                  style: TextStyle(
                                    fontSize: 25.0,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          GridView.builder(
                            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2,
                              mainAxisSpacing: 20,
                              crossAxisSpacing: 20,
                              childAspectRatio: 0.8,
                            ),
                            shrinkWrap: true,
                            itemCount: widget.drivePhotos.length,
                            itemBuilder: (BuildContext context, int index) {
                              return Image.network(widget.drivePhotos[index]);
                            },
                          ),
                          const SizedBox(height: 300),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

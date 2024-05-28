import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:cmsc_23_project/components/backArrow.dart';
import 'package:cmsc_23_project/pages/OrgView/DonationPage/DonationDrive.dart';

class DonorProfilePickUp extends StatefulWidget {
  //TODO: replace with donation class
  final Map<String, dynamic> donation;
  const DonorProfilePickUp(this.donation, {super.key});

  @override
  _DonorProfilePickUpState createState() => _DonorProfilePickUpState();
}

class _DonorProfilePickUpState extends State<DonorProfilePickUp> {
  // Function to show the status change dialog
  void _showStatusChangeDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text(
            'Update Donation\'s Status:',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          content: StatefulBuilder(
            builder: (BuildContext context, StateSetter setState) {
              return SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    RadioListTile<String>(
                      title: const Text('Pending'),
                      value: 'pending',
                      groupValue: widget.donation['status'],
                      onChanged: (String? value) {
                        setState(() {
                          widget.donation['status'] = value!;
                        });
                      },
                      activeColor: Colors.green,
                    ),
                    RadioListTile<String>(
                      title: const Text('Confirmed'),
                      value: 'confirmed',
                      groupValue: widget.donation['status'],
                      onChanged: (String? value) {
                        setState(() {
                          widget.donation['status'] = value!;
                        });
                      },
                      activeColor: Colors.green,
                    ),
                    RadioListTile<String>(
                      title: const Text('Schedule for Pick-Up'),
                      value: 'scheduled-for-pick-up',
                      groupValue: widget.donation['status'],
                      onChanged: (String? value) {
                        setState(() {
                          widget.donation['status'] = value!;
                        });
                      },
                      activeColor: Colors.green,
                    ),
                    RadioListTile<String>(
                      title: const Text('Complete'),
                      value: 'complete',
                      groupValue: widget.donation['status'],
                      onChanged: (String? value) {
                        setState(() {
                          widget.donation['status'] = value!;
                        });
                      },
                      activeColor: Colors.green,
                    ),
                    RadioListTile<String>(
                      title: const Text('Canceled'),
                      value: 'canceled',
                      groupValue: widget.donation['status'],
                      onChanged: (String? value) {
                        setState(() {
                          widget.donation['status'] = value!;
                        });
                      },
                      activeColor: Colors.green,
                    ),
                  ],
                ),
              );
            },
          ),
          actions: <Widget>[
            TextButton(
              onPressed: () {
                Navigator.pop(context); // Close the dialog
              },
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                // Save logic here
                // Update status
                Navigator.pop(context); // Close the dialog
                // Additional logic to reflect the updated status
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
              ),
              child: const Text(
                'Save',
                style: TextStyle(
                  color: Colors.white,
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF23BE61),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 0.0, left: 8.0, right: 8.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Align(
                  alignment: Alignment.topLeft,
                  child: BackArrow(pageToNavigate: DonationDrivePage()),
                ),
                Padding(
                  padding: const EdgeInsets.only(top: 130.0, right: 15.0),
                  child: ElevatedButton(
                    onPressed: _showStatusChangeDialog,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white, 
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 12.0),
                      child: Text(
                        'Change Status',
                        style: TextStyle(
                          color: Color(0xFF23BE61),
                        ),
                      ), 
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.only(bottom: 20.0),
                  child: Container(
                    width: 350,
                    height: 320,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.2),
                          spreadRadius: 2,
                          blurRadius: 10,
                          offset: const Offset(0, 5),
                        ),
                      ],
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(20.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: const [
                              Text(
                                'Name of Donor',
                                style: TextStyle(
                                  fontSize: 30.0,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.black,
                                ),
                              ),
                              Icon(
                                Icons.person,
                                color: Color(0xFF23BE61),
                                size: 80.0,
                              ),
                            ],
                          ),
                          const SizedBox(height: 5),
                          const Text(
                            'Cash Donated: 1000 PHP',
                            style: TextStyle(
                              fontSize: 15.0,
                              color: Colors.black,
                            ),
                          ),
                          const SizedBox(height: 10),
                          const Text(
                            'Clothes Donated: 10 kg',
                            style: TextStyle(
                              fontSize: 15.0,
                              color: Colors.black,
                            ),
                          ),
                          const SizedBox(height: 10),
                          const Text(
                            'Food Donated: 5 kg',
                            style: TextStyle(
                              fontSize: 15.0,
                              color: Colors.black,
                            ),
                          ),
                          const SizedBox(height: 10),
                          const Text(
                            'Necessities Donated: 1 kg',
                            style: TextStyle(
                              fontSize: 15.0,
                              color: Colors.black,
                            ),
                          ),
                          const SizedBox(height: 10),
                          Row(
                            children: [
                              const Icon(
                                Icons.location_pin,
                                color: Colors.black,
                                size: 30,
                              ),
                              const SizedBox(width: 5),
                              const Text(
                                'For Pick Up',
                                style: TextStyle(
                                  fontSize: 20.0,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.black,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 10),
                          Align(
                            alignment:
                          Alignment.bottomRight,
                            child: const Text(
                              'Status: Pending',
                              style: TextStyle(
                                fontSize: 15.0,
                                color: Colors.black,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(bottom: 20.0),
                  child: Container(
                    width: 350,
                    height: 200,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.2),
                          spreadRadius: 2,
                          blurRadius: 10,
                          offset: const Offset(0, 5),
                        ),
                      ],
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(20.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Address:',
                            style: TextStyle(
                              fontSize: 20.0,
                              fontWeight: FontWeight.bold,
                              color: Colors.black,
                            ),
                          ),
                          const SizedBox(height: 5),
                          const Text(
                            'Lorem ipsum',
                            style: TextStyle(
                              fontSize: 15.0,
                              color: Colors.black,
                            ),
                          ),
                          const SizedBox(height: 20),
                          const Text(
                            'Contact Information:',
                            style: TextStyle(
                              fontSize: 20.0,
                              fontWeight: FontWeight.bold,
                              color: Colors.black,
                            ),
                          ),
                          const SizedBox(height: 5),
                          const Text(
                            '+639123456789',
                            style: TextStyle(
                              fontSize: 15.0,
                              color: Colors.black,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

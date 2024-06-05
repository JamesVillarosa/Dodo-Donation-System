import 'package:cmsc_23_project/components/org_navbar.dart';
import 'package:cmsc_23_project/models/donation_model.dart';
import 'package:flutter/material.dart';
import 'package:cmsc_23_project/components/backArrow.dart';
import 'package:cmsc_23_project/screens/OrgView/DonationPage/DonationDrive.dart';
import 'package:provider/provider.dart';
import 'package:cmsc_23_project/providers/donation_provider.dart';
import 'package:cmsc_23_project/models/user_model.dart';
import 'package:cmsc_23_project/providers/user_provider.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class DonorProfileDropOff extends StatefulWidget {
  final Donation donation;
  final String? currentPage;
  const DonorProfileDropOff(this.donation, this.currentPage, {super.key});

  @override
  _DonorProfileDropOffState createState() => _DonorProfileDropOffState();
}

class _DonorProfileDropOffState extends State<DonorProfileDropOff> {
  late Set<String> itemSet;

  @override
  void initState() {
    super.initState();
    itemSet = widget.donation.category[0].split(',').toSet();
  }

  // Function to show the status change dialog
  void _showStatusChangeDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(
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
                      title: Text('Pending'),
                      value: 'pending',
                      groupValue: widget.donation.status,
                      onChanged: (String? value) {
                        setState(() {
                          widget.donation.status = value!;
                        });
                      },
                      activeColor: Colors.green,
                    ),
                    RadioListTile<String>(
                      title: Text('Confirmed'),
                      value: 'confirmed',
                      groupValue: widget.donation.status,
                      onChanged: (String? value) {
                        setState(() {
                          widget.donation.status = value!;
                        });
                      },
                      activeColor: Colors.green,
                    ),
                    RadioListTile<String>(
                      title: Text('Schedule for Pick-Up'),
                      value: 'scheduled-for-pick-up',
                      groupValue: widget.donation.status,
                      onChanged: (String? value) {
                        setState(() {
                          widget.donation.status = value!;
                        });
                      },
                      activeColor: Colors.green,
                    ),
                    RadioListTile<String>(
                      title: Text('Complete'),
                      value: 'complete',
                      groupValue: widget.donation.status,
                      onChanged: (String? value) {
                        setState(() {
                          widget.donation.status = value!;
                        });
                      },
                      activeColor: Colors.green,
                    ),
                    RadioListTile<String>(
                      title: Text('Canceled'),
                      value: 'canceled',
                      groupValue: widget.donation.status,
                      onChanged: (String? value) {
                        setState(() {
                          widget.donation.status = value!;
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
              child: Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () async {
                // Save logic here
                // Update status
                await context.read<DonationProvider>().updateDonation(widget.donation.id, widget.donation.status);
                if (context.mounted) {
                  Navigator.pop(context); // Close the dialog
                }
                // Additional logic to reflect the updated status if needed
                if (context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Status updated to ${widget.donation.status}')),
                  );
                }
                print(widget.currentPage);
                setState(() {});
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
              ),
              child: Text(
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
                if (widget.currentPage == "donationDrive")
                  Align(
                    alignment: Alignment.topLeft,
                    child: BackArrow(pageToNavigate: DonationDrivePage()),
                  ),
                if (widget.currentPage != "donationDrive")
                  Align(
                    alignment: Alignment.topLeft,
                    child: BackArrow(pageToNavigate: OrgNavigationpage(pageIndex: 1)),
                  ),
                Padding(
                  padding: const EdgeInsets.only(top: 200.0, right: 15.0),
                  child: ElevatedButton(
                    onPressed: _showStatusChangeDialog,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 12.0),
                      child: const Text(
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
            child: Center(
              child: Padding(
                padding: const EdgeInsets.only(bottom: 200.0),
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
                  child: FutureBuilder<DocumentSnapshot<Map<String, dynamic>>>(
                    future: context.read<UserProvider>().fetchUserById(widget.donation.source),
                    builder: (context, userSnapshot) {
                      if (userSnapshot.connectionState == ConnectionState.waiting) {
                        return const Center(child: CircularProgressIndicator());
                      }
                      if (userSnapshot.hasError) {
                        return Text('Error: ${userSnapshot.error}');
                      }
                      if (!userSnapshot.hasData || !userSnapshot.data!.exists) {
                        return const Text('Donor not found');
                      }

                      AppUser donor = AppUser.fromJson(userSnapshot.data!.data() as Map<String, dynamic>);

                      return Padding(
                        padding: const EdgeInsets.all(20.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  donor.firstName,
                                  style: const TextStyle(
                                    fontSize: 30.0,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.black,
                                  ),
                                ),
                                const Icon(
                                  Icons.person,
                                  color: Color(0xFF23BE61),
                                  size: 80.0,
                                ),
                              ],
                            ),
                            const SizedBox(height: 5),
                            Text(
                              'Donated: ${widget.donation.category[0]}',
                              style: TextStyle(
                                fontSize: 15.0,
                                color: Colors.black,
                              ),
                            ),
                            const SizedBox(height: 20),
                            if (widget.donation.category[1].isNotEmpty)
                              Text(
                                "Cash Donated: ${widget.donation.category[1]}",
                                style: TextStyle(
                                  fontSize: 15.0,
                                  color: Colors.black,
                                ),
                              ),
                            if (widget.donation.category[1].isNotEmpty) const SizedBox(height: 10),

                            const SizedBox(height: 10),

                            if(!(itemSet.length == 1 && itemSet.contains('Cash')))
                              Text(
                                'Total donation weight: ${widget.donation.weight}kg', // Di ako sure if eto yung tamang word para dito
                                style: TextStyle(
                                  fontSize: 15.0,
                                  color: Colors.black,
                                ),
                              ),
                            if(!(itemSet.length == 1 && itemSet.contains('Cash')))
                              const SizedBox(height: 20),
                            Row(
                              children: [
                                const Icon(
                                  Icons.local_shipping,
                                  color: Colors.black,
                                  size: 30,
                                ),
                                const SizedBox(width: 5),
                                const Text(
                                  'For Drop Off',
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
                              alignment: Alignment.bottomRight,
                              child: Text(
                                'Status: ${widget.donation.status}',
                                style: TextStyle(
                                  fontSize: 15.0,
                                  color: Colors.black,
                                ),
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cmsc_23_project/models/donation_drive.dart';
import 'package:cmsc_23_project/models/organization.dart';
import 'package:cmsc_23_project/providers/donation_drive_provider.dart';
import 'package:cmsc_23_project/providers/organization_provider.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:cmsc_23_project/screens/OrgView/DonationPage/DonationDrive.dart';
import 'package:provider/provider.dart';

class OrgHome extends StatefulWidget {
  const OrgHome({Key? key}) : super(key: key);

  @override
  State<OrgHome> createState() => _OrgHomeState();
}

class _OrgHomeState extends State<OrgHome> {
  late Organization organization;

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: context
          .watch<OrganizationProvider>()
          .fetchOrganizationByOwnerId(FirebaseAuth.instance.currentUser!.uid),
      builder: (BuildContext context, AsyncSnapshot<QuerySnapshot> snapshot) {
        if (!snapshot.hasData) {
          return const Center(
            child: CircularProgressIndicator(),
          );
        } else {
          final orgData = snapshot.data?.docs[0].data() as Map<String, dynamic>;
          organization = Organization.fromMap(
              {...orgData, 'id': snapshot.data?.docs[0].id});
          return Scaffold(
            backgroundColor: const Color(0xFF23BE61),
            body: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 80),
                  const Padding(
                    padding: EdgeInsets.fromLTRB(25, 0, 0, 0),
                    child: Text(
                      'Welcome',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 50,
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(25, 0, 0, 0),
                    child: Text(
                      organization.name,
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 40,
                      ),
                    ),
                  ),
                  const SizedBox(height: 30),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 25.0),
                    child: Row(
                      children: [
                        const Spacer(),
                        TextButton(
                          onPressed: () {
                            _showAddDonationDriveDialog(context);
                          },
                          child: const Row(
                            children: [
                              Text(
                                'Add',
                                style: TextStyle(
                                  color: Color.fromARGB(255, 244, 244, 244),
                                  fontWeight: FontWeight.bold,
                                  fontSize: 20,
                                ),
                              ),
                              SizedBox(width: 5),
                              Icon(
                                Icons.playlist_add,
                                color: Colors.white,
                                size: 30,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                      padding: const EdgeInsets.fromLTRB(20, 0, 20, 0),
                      child: FutureBuilder(
                        future: context
                            .watch<DonationDriveProvider>()
                            .fetchDonationDrivesByOrganizationId(
                                organization.id!),
                        builder: (BuildContext context,
                            AsyncSnapshot<QuerySnapshot> snapshot) {
                          if (!snapshot.hasData) {
                            return const Center(
                              child: CircularProgressIndicator(),
                            );
                          } else {
                            return GridView.builder(
                              gridDelegate:
                                  const SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 2,
                                mainAxisSpacing: 10,
                                crossAxisSpacing: 10,
                                childAspectRatio: 0.8,
                              ),
                              itemCount: snapshot.data?.docs.length,
                              physics: const NeverScrollableScrollPhysics(),
                              shrinkWrap: true,
                              itemBuilder: (context, index) {
                                final donationDriveData =
                                    snapshot.data?.docs[index].data()
                                        as Map<String, dynamic>;
                                final DonationDrive donationDrive =
                                    DonationDrive.fromMap({
                                  ...donationDriveData,
                                  'id': snapshot.data?.docs[index].id
                                });
                                return DonationCard(
                                  donationDrive,
                                  onLongPress: () {
                                    _showAddDonationDriveDialog(
                                        context, donationDrive);
                                  },
                                );
                              },
                            );
                          }
                        },
                      )),
                  const SizedBox(height: 95),
                ],
              ),
            ),
          );
        }
      },
    );
  }

  void _showAddDonationDriveDialog(BuildContext context,
      [DonationDrive? donationDrive]) {
    bool _isSwitched = donationDrive?.isOpen ?? false;
    TextEditingController driveNameController = TextEditingController(
        text: donationDrive?.name ?? '');
    TextEditingController driveDescriptionController = TextEditingController(
        text: donationDrive?.description ?? '');
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Center(
          child: Container(
            width: 3000,
            height: 4000,
            child: AlertDialog(
              title: Text(
                donationDrive == null ? "New Donation Drive" : "Edit Donation Drive",
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                ),
              ),
              content: StatefulBuilder(
                builder: (context, setState) {
                  return Container(
                    constraints: const BoxConstraints(maxWidth: 300, maxHeight: 400),
                    child: SingleChildScrollView(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          TextFormField(
                            decoration: const InputDecoration(
                                labelText: "Donation Drive Name"),
                            controller: driveNameController,
                          ),
                          const SizedBox(height: 10),
                          TextFormField(
                            decoration: const InputDecoration(
                                labelText: "Donation Drive Description"),
                            controller: driveDescriptionController,
                            maxLines: null,
                          ),
                          const SizedBox(height: 10),
                          Row(
                            children: [
                              const Text("Donation Drive Status"),
                              const Spacer(),
                              Switch(
                                value: _isSwitched,
                                onChanged: (value) {
                                  setState(() {
                                    _isSwitched = value;
                                  });
                                },
                                activeColor: Colors.green,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
              actions: <Widget>[
                TextButton(
                  onPressed: () {
                    Navigator.of(context).pop();
                  },
                  child: const Text('Cancel'),
                ),
                ElevatedButton(
                  onPressed: () async {
                    // Save or update functionality
                    if (donationDrive == null) {
                      DonationDrive newDrive = DonationDrive(
                          organization.id!,
                          driveNameController.text,
                          driveDescriptionController.text,
                          [],
                          [],
                          _isSwitched);
                      await context
                          .read<DonationDriveProvider>()
                          .addDonationDrive(newDrive);
                    } else {
                      donationDrive.name = driveNameController.text;
                      donationDrive.description = driveDescriptionController.text;
                      donationDrive.isOpen = _isSwitched;
                      await context
                          .read<DonationDriveProvider>()
                          .editDonationDrive(donationDrive);
                    }

                    Navigator.of(context).pop();
                  },
                  style: ElevatedButton.styleFrom(
                    foregroundColor: Colors.white,
                    backgroundColor: Colors.green,
                  ),
                  child: const Text('Save'),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class DonationCard extends StatefulWidget {
  final VoidCallback? onLongPress;
  final DonationDrive drive;

  const DonationCard(this.drive, {Key? key, this.onLongPress})
      : super(key: key);

  @override
  _DonationCardState createState() => _DonationCardState();
}

class _DonationCardState extends State<DonationCard> {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onLongPress: widget.onLongPress,
      onTap: () {
        context
            .read<DonationDriveProvider>()
            .setViewedDonationDrive(widget.drive);
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const DonationDrivePage()),
        );
      },
      child: SizedBox(
        width: 60,
        child: Card(
          child: Padding(
            padding: const EdgeInsets.all(15.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(10, 0, 0, 0),
                  child: Text(
                    widget.drive.name,
                    style: const TextStyle(
                        fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                ),
                const SizedBox(height: 5),
                Padding(
                  padding: const EdgeInsets.fromLTRB(10, 0, 0, 0),
                  child: Text(
                    widget.drive.description,
                    style: const TextStyle(fontSize: 12),
                  ),
                ),
                const SizedBox(height: 10),
                Padding(
                  padding: const EdgeInsets.fromLTRB(10, 0, 0, 0),
                  child: Text(
                    "${widget.drive.donationsId.length} donors",
                    style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF23BE61)),
                  ),
                ),
                const SizedBox(height: 5),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Switch(
                      value: widget.drive.isOpen,
                      onChanged: (value) async {
                        widget.drive.isOpen = value;
                        await context
                            .read<DonationDriveProvider>()
                            .editDonationDrive(widget.drive);
                      },
                      activeColor: const Color(0xFF23BE61),
                    ),
                    IconButton(
                      onPressed: () async {
                        await context
                            .read<DonationDriveProvider>()
                            .deleteDonationDrive(widget.drive);
                      },
                      icon: const Icon(
                        IconData(0xe517, fontFamily: 'MaterialIcons'),
                        color: Color(0xFF931A25),
                        size: 30,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

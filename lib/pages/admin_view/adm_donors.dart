import 'package:cmsc_23_project/components/admin/adm_navbar.dart';
import 'package:cmsc_23_project/models/dummyModels.dart';
import 'package:cmsc_23_project/pages/admin_view/adm_donor_expanded.dart';
import 'package:cmsc_23_project/pages/admin_view/adm_home.dart';
import 'package:cmsc_23_project/pages/admin_view/adm_pending_expanded.dart';
import 'package:flutter/material.dart';

import 'package:cmsc_23_project/components/backArrow.dart';

class AdminDonors extends StatefulWidget {
  const AdminDonors({Key? key});

  @override
  State<AdminDonors> createState() => _AdminDonorsState();
}

class _AdminDonorsState extends State<AdminDonors> {
  // DUMMY DATA
  List<Donor> donorsList = [
    Donor(
      name: 'John Doe',
      email: 'johndoe@example.com',
      contactNumber: '123-456-7890',
      address: '123 Main St, Cityville',
      donations: [
        Donation(
            amount: 50.0,
            date: DateTime(2022, 5, 10),
            type: DonationType.monetary),
        Donation(
          amount: 0.0,
          date: DateTime(2022, 5, 15),
          type: DonationType.inKind,
          items: [
            Item(name: 'Clothes', quantity: 5),
            Item(name: 'Books', quantity: 10)
          ],
        ),
      ],
    )
  ];

  @override
  final emptyList = const Center(
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(
          Icons.warning_rounded,
          size: 60,
          color: Color(0xFF44CD7B),
        ),
        Text(
          textAlign: TextAlign.center,
          "UH-OH!",
          style: TextStyle(
            color: Color(0xFF44CD7B),
            fontSize: 30,
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          textAlign: TextAlign.center,
          "Looks like there are no registered donors yet.",
          style: TextStyle(
            color: Color(0xFF252525),
          ),
        ),
      ],
    ),
  );

  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF44CD7B),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          Expanded(
            flex: 1,
            child: Flexible(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    flex: 1,
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: MediaQuery.of(context).size.width * 0.075,
                        vertical: MediaQuery.of(context).size.height * 0.05,
                      ),
                      child: const Column(
                        mainAxisAlignment: MainAxisAlignment.end,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          BackArrow(pageToNavigate: AdminNavigationBar()),
                          Flexible(
                            child: Text(
                              "DONORS",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 40,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Expanded(
                    flex: 2,
                    child: ClipRRect(
                      borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(
                            20.0), // Make top-left corner rounded
                        topRight: Radius.circular(
                            20.0), // Make top-right corner rounded
                      ),
                      child: Container(
                        width: double.infinity,
                        color: Colors.white,
                        child: Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal:
                                MediaQuery.of(context).size.width * 0.075,
                            vertical:
                                MediaQuery.of(context).size.height * 0.005,
                          ),
                          child: donorsList.isEmpty
                              ? emptyList
                              : ListView.builder(
                                  itemCount: donorsList.length,
                                  itemBuilder: (context, index) {
                                    final donor = donorsList[index];
                                    final isEvenIndex = index % 2 ==
                                        0; // Check if index is even
                                    final color = isEvenIndex
                                        ? const Color(0xFF44CD7B)
                                        : const Color.fromARGB(
                                            255, 50, 191, 106);
                                    return Card(
                                      color: color,
                                      elevation: 1,
                                      margin: const EdgeInsets.symmetric(
                                          vertical: 6),
                                      child: ListTile(
                                        iconColor: const Color.fromARGB(
                                            255, 100, 231, 152),
                                        leading: const Icon(
                                          Icons.person,
                                          color: Colors.white,
                                          size: 50,
                                        ),
                                        title: Text(
                                          donor.name,
                                          style: const TextStyle(
                                            color: Color(0xFFFFFFFF),
                                            fontSize: 21,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                        subtitle: Text(
                                          donor.email,
                                          style: const TextStyle(
                                            color: Color(0xFFFFFFFF),
                                            fontSize: 15,
                                            fontWeight: FontWeight.w300,
                                          ),
                                        ),
                                        trailing: const Icon(
                                          Icons.arrow_forward_ios_rounded,
                                          color: Colors.white,
                                          size: 20,
                                        ),
                                        onTap: () {
                                          Navigator.of(context).push(
                                            MaterialPageRoute(
                                              builder: (context) =>
                                                  DonorExpanded(donor: donor),
                                            ),
                                          );
                                        },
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
            ),
          ),
        ],
      ),
    );
  }
}

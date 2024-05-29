import 'package:cmsc_23_project/components/admin/adm_navbar.dart';
import 'package:cmsc_23_project/models/dummyModels.dart';
import 'package:cmsc_23_project/screens/admin_view/adm_home.dart';
import 'package:cmsc_23_project/screens/admin_view/adm_pending_expanded.dart';
import 'package:flutter/material.dart';

import 'package:cmsc_23_project/components/back_arrow.dart';

class AdminPending extends StatefulWidget {
  const AdminPending({Key? key});

  @override
  State<AdminPending> createState() => _AdminPendingState();
}

class _AdminPendingState extends State<AdminPending> {
  // DUMMY DATA
  List<Organization> pendingList = [
    Organization(
        name: "Organization One",
        email: "org1@example.com",
        contact: "123-456-7890",
        address: "123 First St, City, Country",
        proofImages: ["assets/image7.jpg"],
        initiatives: []),
    Organization(
        name: "Organization Two",
        email: "org2@example.com",
        contact: "098-765-4321",
        address: "456 Second St, City, Country",
        proofImages: ["assets/image7.jpg"],
        initiatives: []),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF23BE61),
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
                          SizedBox(height: 50),
                          BackArrow(pageToNavigate: AdminNavigationBar()),
                          SizedBox(height: 50),
                          Flexible(
                            child: Text(
                              "PENDING FOR APPROVAL",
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
                          child: pendingList.isEmpty
                              ? const Center(
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Icon(
                                        Icons.celebration_rounded,
                                        size: 60,
                                        color: Color(0xFF23BE61),
                                      ),
                                      Text(
                                        textAlign: TextAlign.center,
                                        "HOORAY!",
                                        style: TextStyle(
                                          color: Color(0xFF23BE61),
                                          fontSize: 30,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      Text(
                                        textAlign: TextAlign.center,
                                        "There are currently no pending requests.",
                                        style: TextStyle(
                                          color: Color(0xFF252525),
                                        ),
                                      ),
                                    ],
                                  ),
                                )
                              : ListView.builder(
                                  itemCount: pendingList.length,
                                  itemBuilder: (context, index) {
                                    final organization = pendingList[index];
                                    final isEvenIndex = index % 2 ==
                                        0; // Check if index is even
                                    final color = isEvenIndex
                                        ? const Color(0xFF23BE61)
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
                                          Icons.group_rounded,
                                          color: Colors.white,
                                          size: 50,
                                        ),
                                        title: Text(
                                          organization.name,
                                          style: const TextStyle(
                                            color: Color(0xFFFFFFFF),
                                            fontSize: 21,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                        subtitle: Text(
                                          organization.email,
                                          style: const TextStyle(
                                            color: Color(0xFFFFFFFF),
                                            fontSize: 15,
                                            fontWeight: FontWeight.w300,
                                          ),
                                        ),
                                        onTap: () async {
                                          Navigator.of(context).push(
                                            MaterialPageRoute(
                                              builder: (context) =>
                                                  PendingOrganization(
                                                      pendingOrg: organization),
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

import 'package:cmsc_23_project/components/admin/adm_navbar.dart';
import 'package:cmsc_23_project/models/dummyModels.dart';
import 'package:cmsc_23_project/screens/admin_view/adm_home.dart';
import 'package:cmsc_23_project/screens/admin_view/adm_organization_expanded.dart';
import 'package:flutter/material.dart';

import 'package:cmsc_23_project/components/back_arrow.dart';

class AdminOrganization extends StatefulWidget {
  const AdminOrganization({Key? key});

  @override
  State<AdminOrganization> createState() => _AdminOrganizationState();
}

class _AdminOrganizationState extends State<AdminOrganization> {
  // DUMMY DATA
  List<Organization> organizationList = [
    Organization(
      name: 'Charity Organization',
      email: 'contact@charity.org',
      contact: '123-456-7890',
      address: '123 Charity Lane',
      proofImages: [
        'assets/image1.png',
        'assets/image2.png',
        'assets/image3.png'
      ],
      initiatives: [
        Initiative(
          name: 'Medical Aid',
          createdDate: DateTime(2023, 6, 15),
          organizer: 'Jane Smith',
          description: 'Providing medical aid to underprivileged communities.',
        ),
        Initiative(
          name: 'Food Drive',
          createdDate: DateTime(2023, 5, 1),
          organizer: 'John Doe',
          description: 'A community food drive to help those in need.',
        ),
        Initiative(
          name: 'Educational Support',
          createdDate: DateTime(2023, 7, 20),
          organizer: 'Michael Johnson',
          description: 'Supporting education for children in rural areas.',
        )
      ],
    ),
  ];

  final emptyList = const Center(
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(
          Icons.warning_rounded,
          size: 60,
          color: Color(0xFF23BE61),
        ),
        Text(
          textAlign: TextAlign.center,
          "UH-OH!",
          style: TextStyle(
            color: Color(0xFF23BE61),
            fontSize: 30,
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          textAlign: TextAlign.center,
          "Looks like there are no registered organizations yet.",
          style: TextStyle(
            color: Color(0xFF252525),
          ),
        ),
      ],
    ),
  );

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
                              "ORGANIZATIONS",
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
                          child: organizationList.isEmpty
                              ? emptyList
                              : ListView.builder(
                                  itemCount: organizationList.length,
                                  itemBuilder: (context, index) {
                                    final organization =
                                        organizationList[index];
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
                                        trailing: const Icon(
                                          Icons.arrow_forward_ios_rounded,
                                          color: Colors.white,
                                          size: 20,
                                        ),
                                        onTap: () {
                                          Navigator.of(context).push(
                                            MaterialPageRoute(
                                              builder: (context) =>
                                                  OrganizationExpanded(
                                                      organization:
                                                          organization),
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

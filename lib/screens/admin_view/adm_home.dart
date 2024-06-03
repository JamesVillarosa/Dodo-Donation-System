import 'package:cmsc_23_project/components/admin/adm_navcard.dart';
import 'package:cmsc_23_project/screens/admin_view/adm_donors.dart';
import 'package:cmsc_23_project/screens/admin_view/adm_organizations.dart';
import 'package:cmsc_23_project/screens/admin_view/adm_pending.dart';
import 'package:flutter/material.dart';

class AdminHome extends StatefulWidget {
  const AdminHome({Key? key});

  @override
  State<AdminHome> createState() => _AdminHomeState();
}

class _AdminHomeState extends State<AdminHome> {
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
            child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: MediaQuery.of(context).size.width * 0.075,
                  vertical: MediaQuery.of(context).size.height * 0.05,
                ),
                child: Flexible(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Expanded(
                          flex: 1,
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              
                              SizedBox(height: 20),
                              
                              Text(
                                "Administrator",
                                style: TextStyle(
                                  color: Colors
                                      .white, // Set the text color to contrast with the background color
                                  fontSize: 35,
                                  fontWeight:
                                      FontWeight.bold, // Apply bold font weight
                                ),
                              ),
                            ],
                          )),
                      Expanded(
                        flex: 7,
                        child: SingleChildScrollView(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              NavCard(
                                onTap: () async {
                                  Navigator.of(context).push(
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          const AdminPending(),
                                    ),
                                  );
                                },
                                icon: Icons.timelapse_rounded,
                                title: "Pending",
                                subtitle: "New accounts for approval",
                              ),
                              const SizedBox(height: 10),
                              NavCard(
                                onTap: () async {
                                  Navigator.of(context).push(
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          const AdminOrganization(),
                                    ),
                                  );
                                },
                                icon: Icons.groups_2_rounded,
                                title: "Organizations",
                                subtitle: "See all registered organizations",
                              ),
                              const SizedBox(height: 10),
                              NavCard(
                                onTap: () async {
                                  Navigator.of(context).push(
                                    MaterialPageRoute(
                                      builder: (context) => const AdminDonors(),
                                    ),
                                  );
                                },
                                icon: Icons.handshake,
                                title: "Donors",
                                subtitle: "See all donors & donations",
                              ),

                              const SizedBox(height: 20),
                            ],
                          ),
                        ),
                      )
                    ],
                  ),
                )),
          ),
        ],
      ),
    );
  }
}

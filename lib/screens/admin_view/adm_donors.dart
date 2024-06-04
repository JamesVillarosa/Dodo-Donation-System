import 'package:cmsc_23_project/components/admin/adm_navbar.dart';
import 'package:cmsc_23_project/screens/admin_view/adm_donor_expanded.dart';
import 'package:cmsc_23_project/screens/admin_view/adm_home.dart';
import 'package:cmsc_23_project/screens/admin_view/adm_pending_expanded.dart';
import 'package:cmsc_23_project/components/back_arrow.dart';
import 'package:cmsc_23_project/providers/user_provider.dart';
import 'package:cmsc_23_project/models/user_model.dart';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:cloud_firestore/cloud_firestore.dart';


class AdminDonors extends StatefulWidget {
  const AdminDonors({Key? key});

  @override
  State<AdminDonors> createState() => _AdminDonorsState();
}

class _AdminDonorsState extends State<AdminDonors> {
  @override
  void initState() {
    super.initState();
    Provider.of<UserProvider>(context, listen: false).fetchUsers();
  }

  Widget build(BuildContext context) {
    final _userProvider = Provider.of<UserProvider>(context);
    final userStream = _userProvider.users;
    Map<String, dynamic> donor = {};

    return Scaffold(
      backgroundColor: const Color(0xFF23BE61),
      body: StreamBuilder<QuerySnapshot>(
        stream: userStream,
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return Center(
              child: CircularProgressIndicator(),
            );
          }

          final users = snapshot.data!.docs;
          return Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: MediaQuery.of(context).size.width * 0.075,
                  vertical: MediaQuery.of(context).size.height * 0.05,
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: 50),
                    BackArrow(pageToNavigate: AdminNavigationBar()),
                    SizedBox(height: 50),
                    Text(
                      "DONORS",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 40,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: ClipRRect(
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(20.0),
                    topRight: Radius.circular(20.0),
                  ),
                  child: Container(
                    width: double.infinity,
                    color: Colors.white,
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: MediaQuery.of(context).size.width * 0.075,
                        vertical: MediaQuery.of(context).size.height * 0.005,
                      ),
                      child: users.isEmpty
                          ? _emptyListWidget()
                          : ListView.builder(
                              itemCount: users.length,
                              itemBuilder: (context, index) {
                                AppUser user = AppUser.fromJson(users[index].data() as Map<String, dynamic>);
                                if (user.userType != "donor") {
                                  return SizedBox.shrink(); // Skip if not a donor
                                }
                                Map<String, dynamic> donor = users[index].data() as Map<String, dynamic>; 
                                donor['id'] = snapshot.data?.docs[index].id;
                                final isEvenIndex = index % 2 == 0;
                                final color = isEvenIndex
                                    ? const Color(0xFF23BE61)
                                    : const Color.fromARGB(255, 50, 191, 106);
                                return Card(
                                  color: color,
                                  elevation: 1,
                                  margin: const EdgeInsets.symmetric(vertical: 6),
                                  child: ListTile(
                                    iconColor: const Color.fromARGB(255, 100, 231, 152),
                                    leading: const Icon(
                                      Icons.person,
                                      color: Colors.white,
                                      size: 50,
                                    ),
                                    title: Text(
                                      user.firstName,
                                      style: const TextStyle(
                                        color: Color(0xFFFFFFFF),
                                        fontSize: 21,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                    subtitle: Text(
                                      user.userEmail,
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
                                          builder: (context) => DonorExpanded(donor: donor),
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
          );
        },
      ),
    );
  }

  Widget _emptyListWidget() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.warning_rounded,
            size: 60,
            color: Color(0xFF44CD7B),
          ),
          Text(
            "UH-OH!",
            style: TextStyle(
              color: Color(0xFF44CD7B),
              fontSize: 30,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            "Looks like there are no registered donors yet.",
            style: TextStyle(
              color: Color(0xFF252525),
            ),
          ),
        ],
      ),
    );
  }
}
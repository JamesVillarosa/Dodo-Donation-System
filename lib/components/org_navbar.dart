import 'package:cmsc_23_project/screens/OrgView/HomePage/OrgHomepage.dart';
import 'package:cmsc_23_project/screens/OrgView/DonationPage/DonationDrive.dart';
import 'package:cmsc_23_project/screens/OrgView/Account%20Page/AccountPage.dart';
import 'package:cmsc_23_project/providers/user_auth_provider.dart';
import 'package:cmsc_23_project/screens/homepage.dart';
import 'package:cmsc_23_project/screens/login.dart';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class OrgNavigationpage extends StatefulWidget {
  const OrgNavigationpage({Key? key});

  @override
  State<OrgNavigationpage> createState() => _NavBarState();
}

class _NavBarState extends State<OrgNavigationpage> {
  int pageIndex = 0;

  //list of pages to navigate
  List<Widget> pageList = [
    const OrgHome(),
    const DonationDrivePage(),
    const OrgProfile(),
  ];

  Future<void> signOut() async {
    await context.read<UserAuthProvider>().signOut();
    if (mounted) {
      Navigator.of(context).push(
        MaterialPageRoute(builder: (context) => const HomePage()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: pageList[
            pageIndex], // change what's in the ui depending on the pageIndex
      ),
      extendBody: true, // extends the body behind the bottom navigation bar
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(30),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(30),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withOpacity(0.5),
                spreadRadius: 3,
                blurRadius: 7,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: const BorderRadius.all(
              Radius.circular(30),
            ),
            child: BottomNavigationBar(
              backgroundColor:
                  Colors.white, // set background color to transparent
              selectedItemColor: const Color(0xFF44CD7B),
              type: BottomNavigationBarType.fixed,
              onTap: (index) async {
                if (index == 3) {
                  // Sign Out
                  await signOut();
                } else {
                  setState(() {
                    pageIndex = index;
                  });
                }
              },
              currentIndex: pageIndex, // update the button being selected
              items: const [
                BottomNavigationBarItem(
                  icon: Icon(IconData(0xf7f5, fontFamily: 'MaterialIcons')),
                  label: "Home",
                ),
                BottomNavigationBarItem(
                  icon: Icon(IconData(0xf01d4, fontFamily: 'MaterialIcons')),
                  label: "Donation",
                ),
                BottomNavigationBarItem(
                  icon: Icon(IconData(0xf522, fontFamily: 'MaterialIcons')),
                  label: "Account",
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.exit_to_app_rounded),
                  label: "Sign Out",
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

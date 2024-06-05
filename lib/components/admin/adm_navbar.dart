import 'package:cmsc_23_project/screens/admin_view/adm_home.dart';
import 'package:cmsc_23_project/screens/homepage.dart';
import 'package:cmsc_23_project/screens/login.dart';
import 'package:cmsc_23_project/providers/user_auth_provider.dart';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class AdminNavigationBar extends StatefulWidget {
  const AdminNavigationBar({Key? key});

  @override
  State<AdminNavigationBar> createState() => _AdminNavigationBarState();
}

class _AdminNavigationBarState extends State<AdminNavigationBar> {
  int pageIndex = 0;

  // List of pages to navigate
  List<Widget> pageList = [
    const AdminHome(),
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
            pageIndex], // Change what's in the UI depending on the pageIndex
      ),
      extendBody: true, // Extends the body behind the bottom navigation bar
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(30),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(15),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withOpacity(0.2),
                spreadRadius: 3,
                blurRadius: 7,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: const BorderRadius.all(
              Radius.circular(15),
            ),
            child: BottomNavigationBar(
              backgroundColor: Colors.white, // Set background color to white
              selectedItemColor: const Color(0xFF44CD7B),
              type: BottomNavigationBarType.fixed,
              onTap: (index) async {
                if (index == 1) {
                  // Sign Out
                  await signOut();
                } else {
                  setState(() {
                    pageIndex = index;
                  });
                }
              },
              currentIndex: pageIndex, // Update the button being selected
              items: const [
                BottomNavigationBarItem(
                  icon: Icon(Icons.home_rounded),
                  label: "Home",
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

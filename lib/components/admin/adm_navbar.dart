import 'package:cmsc_23_project/pages/admin_view/adm_home.dart';
import 'package:cmsc_23_project/pages/admin_view/adm_pending.dart';
import 'package:flutter/material.dart';

class AdminNavigationBar extends StatefulWidget {
  const AdminNavigationBar({Key? key});

  @override
  State<AdminNavigationBar> createState() => _AdminNavigationBarState();
}

class _AdminNavigationBarState extends State<AdminNavigationBar> {
  int pageIndex = 0;

  //list of pages to navigate
  List<Widget> pageList = [
    const AdminHome(),
    const AdminPending(),
  ];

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
              backgroundColor:
                  Colors.white, // set background color to transparent
              selectedItemColor: const Color(0xFF44CD7B),
              type: BottomNavigationBarType.fixed,
              onTap: (index) {
                setState(() {
                  pageIndex = index;
                });
              },
              currentIndex: pageIndex, // update the button being selected
              items: const [
                BottomNavigationBarItem(
                  icon: Icon(Icons.home_rounded),
                  label: "Home",
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.timelapse_rounded),
                  label: "Pending",
                ),
                // BottomNavigationBarItem(
                //   icon: Icon(Icons.groups_2_rounded),
                //   label: "Organizations",
                // ),
                // BottomNavigationBarItem(
                //   icon: Icon(Icons.handshake),
                //   label: "Donors",
                // ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

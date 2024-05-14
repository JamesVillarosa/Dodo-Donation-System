import 'package:cmsc_23_project/pages/exampleComponents/UseComponents.dart';
import 'package:cmsc_23_project/pages/exampleComponents/comp1.dart';
import 'package:cmsc_23_project/pages/exampleComponents/comp2.dart';
import 'package:flutter/material.dart';

class NavigationPage extends StatefulWidget {
  const NavigationPage({super.key});

  @override
  State<NavigationPage> createState() => _NavBarState();
}

class _NavBarState extends State<NavigationPage> {
  int pageIndex = 0;

  //list of pages to navigate
  List <Widget> pageList = [
    const ExampleComponents(),
    const ExampleComponents1(),
    const ExampleComponents2()
  ]; 


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child:pageList[pageIndex] , // change what's in the ui depending on the pageIndex
      ),

      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(30),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(30),
            boxShadow: [
              BoxShadow(  // floating effect
                color: Colors.grey.withOpacity(0.5),
                spreadRadius: 3,
                blurRadius: 7,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          
          child: ClipRRect( // for rounded corners
            borderRadius: const BorderRadius.all(
                Radius.circular(30),
              ),
            child: BottomNavigationBar(
              selectedItemColor: const Color(0xFF44CD7B),
              type: BottomNavigationBarType.fixed,
              onTap: (index){
                setState(() {
                  pageIndex = index;
                });
              },
            
              currentIndex: pageIndex, // update the button being selected
            
              items: const [
                BottomNavigationBarItem(icon: Icon(IconData(0xf7f5, fontFamily: 'MaterialIcons')), label: "Home"),
                BottomNavigationBarItem(icon: Icon(IconData(0xf01d4, fontFamily: 'MaterialIcons')), label: "Donate"),
                BottomNavigationBarItem(icon: Icon(IconData(0xf522, fontFamily: 'MaterialIcons')), label: "Account")
              ],),
          ),
        ),),);}}
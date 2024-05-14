import 'package:cmsc_23_project/components/navbar.dart';
import 'package:cmsc_23_project/pages/exampleComponents/UseComponents.dart';
import 'package:flutter/material.dart';


void main(){
  runApp(const MyApp());
}

// method to define theme data (for more organization of codes)

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: 'How to use components',
      home: NavigationPage(), // main widget
    );
  }
}
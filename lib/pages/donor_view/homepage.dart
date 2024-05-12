import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class DonorHome extends StatefulWidget {
  const DonorHome({super.key});

  @override
  State<DonorHome> createState() => _DonorHomeState();
}

class _DonorHomeState extends State<DonorHome> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Column(
          children: [
      
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 25.0),
              child: Text(
                '"Hi, User!',
                style: TextStyle(
                  color: Color(0xFF3D3B40),
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ),
                
            const SizedBox(height: 10),
                
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 25.0),
              child: Text(
                'Welcome to the App Name!',
                style: TextStyle(
                  color: Color(0xFFFFFFFF),
                  fontStyle: FontStyle.italic,
                ),
              ),
            ),

            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 25.0),
              child: Text(
                'Shorcuts',
                style: TextStyle(
                  color: Color(0xFFFFFFFF),
                  fontStyle: FontStyle.italic,
                ),
              ),
            ),
      
            SizedBox(
              height: 140,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  Card(
                    child: Container(
                      margin: const EdgeInsets.all(15),
                      child: Column(
                         mainAxisAlignment: MainAxisAlignment.center,
                         crossAxisAlignment: CrossAxisAlignment.center,
                         children: [
                          SizedBox(
                            height: 70,
                            width: 110,
                          )
                         ],
                      ),
                    ),
                  )
                ],
              ),
            ),
          ],
        )
      ),
    );
  }
}
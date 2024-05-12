import 'package:flutter/cupertino.dart';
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
    return Scaffold(
      backgroundColor: const Color(0xFF23BE61),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 100),

          const Padding(
            padding: EdgeInsets.fromLTRB(25, 0, 0, 0),
            child: Text(
                'Hi, User!',
                style: TextStyle(
                  color: Color(0xFF3D3B40),
                  fontWeight: FontWeight.bold,
                  fontSize: 50,
                ),
            ),
          ),  
          const Padding(
            padding: EdgeInsets.fromLTRB(25, 0, 25, 0),
            child: Text(
              'Welcome to the App Name!',
              style: TextStyle(
                color: Color(0xFF3D3B40),
                fontStyle: FontStyle.italic,
              ),
            ),
          ),

          const SizedBox(height: 30),

          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 25.0),
            child: Text(
              'Shorcuts',
              style: TextStyle(
                color: Color(0xFF3D3B40),
                fontWeight: FontWeight.bold
              ),
            ),
          ),


          //cards for shortcuts
          Padding(
            padding: const EdgeInsets.fromLTRB(25, 0, 25, 0),
            child: SizedBox(
              height: 200,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [
    
                  Card(
                    child: Container(
                      margin: const EdgeInsets.all(15),
                      child: const Column(
                         mainAxisAlignment: MainAxisAlignment.center,
                         crossAxisAlignment: CrossAxisAlignment.center,
                         children: [
                          SizedBox(
                            height: 70,
                            width: 120,
                            child: Icon(
                              IconData(0xe4f8, fontFamily: 'MaterialIcons'),
                            ),
                          ),
                          SizedBox(height: 10),
                          Text(
                            'Donation Status'
                          )
                         ],
                      ),
                    ),
                  ),
    
    
    
                  const SizedBox(width: 5),
            
                  Card(
                    child: Container(
                      margin: const EdgeInsets.all(15),
                      child: const Column(
                         mainAxisAlignment: MainAxisAlignment.center,
                         crossAxisAlignment: CrossAxisAlignment.center,
                         children: [
                          SizedBox(
                            height: 70,
                            width: 120,
                            child: Icon(
                              IconData(0xf637, fontFamily: 'MaterialIcons')
                            ),
                          ),
                          SizedBox(height: 10),
            
                          Text(
                            'Affiliated Donation'
                          )
                         ],
                      ),
                    ),
                  ),
    
                  const SizedBox(width: 5),
            
                  Card(
                    child: Container(
                      margin: const EdgeInsets.all(15),
                      child: const Column(
                         mainAxisAlignment: MainAxisAlignment.center,
                         crossAxisAlignment: CrossAxisAlignment.center,
                         children: [
                          SizedBox(
                            height: 70,
                            width: 120,
                            child: Icon(
                              IconData(0xf0870, fontFamily: 'MaterialIcons')
                            ),
                          ),
                          SizedBox(height: 10),
            
                          Text(
                            'Account'
                          )
                         ],
                      ),
                    ),
                  )
            
            
                ],
              ),
            ),
          ),
        
          Expanded(
            child: ClipRRect(
              borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(30.0),
              topRight: Radius.circular(30.0),
            ),
              child: Container(
                color: Colors.white 
              ),
            ),
          )
        ],

        
      )
    );
  }
}
import 'package:cmsc_23_project/components/buttons.dart';
import 'package:flutter/material.dart';

class DropOff extends StatelessWidget {
  const DropOff({super.key});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: const BorderRadius.only(
        topLeft: Radius.circular(30.0),
        topRight: Radius.circular(30.0),
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          return Container(
            width: 900,
            height: 1000,
            color: Colors.white,// Fill available height
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const SizedBox(height: 5),

                    const Text(
                      'Date and Time*',
                      style: TextStyle(
                        fontSize: 20.0,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(width: 5),

                    
                    const Text(
                      'check items that you wish to donate',
                      style: TextStyle(
                        color: Color(0xFF3D3B40),
                        fontSize: 12,
                        fontWeight: FontWeight.normal,
                        fontStyle: FontStyle.italic,
                      ),
                    ),

                    Container(

                    ),


                    const SizedBox(height: 20),


                    CustomButton(
                      onTap: () {
                        // okay na donate na sha
                      },
                      text: "SAVE QR CODE"
                    ),
                    
                    const SizedBox(height: 200),
                
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

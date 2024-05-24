import 'package:cmsc_23_project/components/buttons.dart';
import 'package:cmsc_23_project/screens/DonorView/donorDonates/qrPage.dart';
import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';

class DateAndTime extends StatefulWidget {
  final void Function(String view) onNext;
  
  const DateAndTime({super.key, required this.onNext});

  @override
  State<DateAndTime> createState() => _DateAndTimeState();
}

class _DateAndTimeState extends State<DateAndTime> {
  String? _selectedTransportService;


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

                    //1. pick transport service

                    const Text(
                      'Transport Service:*',
                      style: TextStyle(
                        fontSize: 20.0,
                        fontWeight: FontWeight.bold,
                      ),
                    ),


                    const SizedBox(height: 5),


                    Padding(
                      padding: const EdgeInsets.fromLTRB(15, 0, 15, 0),
                      child: DropdownButtonFormField(
                        value: _selectedTransportService,
                        items: <String>['Pick-up', 'Drop-off']
                            .map<DropdownMenuItem<String>>((String value) {
                          return DropdownMenuItem<String>(
                            value: value,
                            child: Text(value),
                          );
                        }).toList(),
                        onChanged: (String? newValue) {
                          setState(() {
                            _selectedTransportService = newValue;
                          });
                        },
                        decoration: InputDecoration(
                          contentPadding:
                              const EdgeInsets.symmetric(vertical: 5.0, horizontal: 10.0),
                          enabledBorder: OutlineInputBorder(
                            borderSide: const BorderSide(color: Color(0xFF23BE61)),
                            borderRadius: BorderRadius.circular(10.0),
                          ),
                          focusedBorder: const OutlineInputBorder(
                            borderSide: BorderSide(color: Color(0xFF23BE61)),
                          ),
                          fillColor: const Color(0xFFFFFFFF),
                          filled: true,
                        ),
                      ),
                    ),

                    const SizedBox(height: 10),


                    //2. pick date and time

                    const Text(
                      'Date and Time*',
                      style: TextStyle(
                        fontSize: 20.0,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(width: 5),

                    
                    const Text(
                      'select date and time of pick-up/drop-off',
                      style: TextStyle(
                        color: Color(0xFF3D3B40),
                        fontSize: 12,
                        fontWeight: FontWeight.normal,
                        fontStyle: FontStyle.italic,
                      ),
                    ),

                    const SizedBox(height: 15),


                    //this is a static calendar only
                    // add a backend so that user will be able to pick a date
                    // check: https://pub.dev/packages/table_calendar
                    TableCalendar(
                      firstDay: DateTime.utc(2010, 10, 16),
                      lastDay: DateTime.utc(2030, 3, 14),
                      focusedDay: DateTime.now(),
                      calendarStyle: const CalendarStyle(
                        todayDecoration: BoxDecoration(
                          color: Color(0xFF44CD7B),
                          shape: BoxShape.circle
                        ),
                        selectedDecoration: BoxDecoration(
                          color: Color(0xFF44CD7B),
                          shape: BoxShape.circle
                        )
                      ),
                    ),


                    const SizedBox(height: 20),


                    CustomButton(
                      onTap: () {
                        if (_selectedTransportService == 'Pick-up') {
                          widget.onNext('pickUp');
                        } else { // else if drop-off go to save qr
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(builder: (context) => const SaveQRPage()),
                          );
                        }
                      },
                      text: "NEXT"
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
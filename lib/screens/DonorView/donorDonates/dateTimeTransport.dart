import 'package:cmsc_23_project/components/buttons.dart';
import 'package:cmsc_23_project/screens/DonorView/donorDonates/qrPage.dart';
import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:cmsc_23_project/models/donation_model.dart';
import 'package:cmsc_23_project/providers/donation_provider.dart';
import 'package:provider/provider.dart';


class DateAndTime extends StatefulWidget {
  final void Function(String, Map<String, dynamic>) onNext;
  final Map<String, dynamic> donationInfo;
  
  const DateAndTime({super.key, required this.onNext, required this.donationInfo});

  @override
  State<DateAndTime> createState() => _DateAndTimeState();
}

class _DateAndTimeState extends State<DateAndTime> {
  String? _selectedTransportService;
  DateTime? _selectedDate;
  TimeOfDay? _selectedTime;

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

                    // const Text(
                    //   'Transport Service:*',
                    //   style: TextStyle(
                    //     fontSize: 20.0,
                    //     fontWeight: FontWeight.bold,
                    //   ),
                    // ),


                    // const SizedBox(height: 5),


                    // Padding(
                    //   padding: const EdgeInsets.fromLTRB(15, 0, 15, 0),
                    //   child: DropdownButtonFormField(
                    //     value: _selectedTransportService,
                    //     items: <String>['Pick-up', 'Drop-off']
                    //         .map<DropdownMenuItem<String>>((String value) {
                    //       return DropdownMenuItem<String>(
                    //         value: value,
                    //         child: Text(value),
                    //       );
                    //     }).toList(),
                    //     onChanged: (String? newValue) {
                    //       setState(() {
                    //         _selectedTransportService = newValue;
                    //       });
                    //     },
                    //     decoration: InputDecoration(
                    //       contentPadding:
                    //           const EdgeInsets.symmetric(vertical: 5.0, horizontal: 10.0),
                    //       enabledBorder: OutlineInputBorder(
                    //         borderSide: const BorderSide(color: Color(0xFF23BE61)),
                    //         borderRadius: BorderRadius.circular(10.0),
                    //       ),
                    //       focusedBorder: const OutlineInputBorder(
                    //         borderSide: BorderSide(color: Color(0xFF23BE61)),
                    //       ),
                    //       fillColor: const Color(0xFFFFFFFF),
                    //       filled: true,
                    //     ),
                    //   ),
                    // ),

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
                      firstDay: DateTime.now(),
                      lastDay: DateTime.utc(2030, 3, 14),
                      focusedDay: _selectedDate ?? DateTime.now(),
                      selectedDayPredicate: (day) => isSameDay(_selectedDate, day),
                      onDaySelected: (selectedDay, focusedDay) {
                        setState(() {
                          _selectedDate = selectedDay;
                        });
                      },
                      calendarStyle: const CalendarStyle(
                        todayDecoration: BoxDecoration(
                          color: Color(0xFFB4B4B8),
                          shape: BoxShape.circle,
                        ),
                        selectedDecoration: BoxDecoration(
                          color: Color(0xFF44CD7B),
                          shape: BoxShape.circle,
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                    ElevatedButton(
                      onPressed: () async {
                        TimeOfDay? picked = await showTimePicker(
                          context: context,
                          initialTime: TimeOfDay.now(),
                        );
                        if (picked != null && picked != _selectedTime) {
                          setState(() {
                            _selectedTime = picked;
                          });
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFFFFFFF),
                        side: const BorderSide(color: Color(0xFF23BE61)),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10.0),
                        ),
                      ),
                      child: Text(
                        _selectedTime == null
                            ? 'Select time'
                            : 'Selected time: ${_selectedTime!.format(context)}',
                        style: const TextStyle(color: Colors.black),
                      ),
                    ),

                    const SizedBox(height: 20),

                    CustomButton(
                      onTap: () async {
                        if (_selectedDate != null && _selectedTime != null && _selectedTransportService != null) {
                          DateTime combinedDateTime = DateTime(
                            _selectedDate!.year,
                            _selectedDate!.month,
                            _selectedDate!.day,
                            _selectedTime!.hour,
                            _selectedTime!.minute,
                          );
                          String iso8601DateTime = combinedDateTime.toIso8601String();

                          Map<String, dynamic> updatedDonationInfo = {
                            ...widget.donationInfo,
                            'date': iso8601DateTime,
                            'mode': _selectedTransportService,
                          };
                          if (_selectedTransportService == 'Pick-up') {
                            widget.onNext('pickUp', updatedDonationInfo);
                          } else {
                            Donation temp = Donation(
                              source: updatedDonationInfo['source'],
                              target: updatedDonationInfo['target'],
                              category: List<String>.from(updatedDonationInfo['category']),
                              mode: updatedDonationInfo['mode'],
                              weight: updatedDonationInfo['weight'],
                              photo: updatedDonationInfo['photo'],
                              date: DateTime.parse(updatedDonationInfo['date']),
                              status: 'pending',
                              pickUp: [],
                            );

                            var donationProvider = context.read<DonationProvider>(); // Reads all the functions in the provider
                            final donationId = await donationProvider.addDonation(temp);

                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(builder: (context) => SaveQRPage(donationId)),
                            );
                          }
                        } else {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('Please select a date, time, and transport service.')),
                          );
                        }
                      },
                      text: "NEXT",
                    ),
                    
                    //const SizedBox(height: 200),
                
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
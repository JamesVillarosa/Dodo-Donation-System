import 'package:cmsc_23_project/components/buttons.dart';
import 'package:cmsc_23_project/components/formField.dart';
import 'package:cmsc_23_project/screens/DonorView/donorDonates/donationSuccess.dart';
import 'package:flutter/material.dart';
import 'package:cmsc_23_project/models/donation_model.dart';
import 'package:cmsc_23_project/providers/donation_provider.dart';
import 'package:provider/provider.dart';

//addressFrom --> address of the donor if they want pick up
// donationForm --> what item to donate, transport service, weight, photo
//dropOff --> contains qr code
//DonorDonor --> main page

class FormAddress extends StatefulWidget {
  final void Function(String, Map<String, dynamic>) onNext;
  final Map<String, dynamic> donationInfo;
  
  const FormAddress({super.key, required this.onNext, required this.donationInfo});

  @override
  State<FormAddress> createState() => _FormAddressState();
}

class _FormAddressState extends State<FormAddress> {

  final add1Controller = TextEditingController();
  final add2Controller = TextEditingController();
  final cityController = TextEditingController();
  final provinceController = TextEditingController();
  final zipCodeController = TextEditingController();
  final numberController = TextEditingController();

  final _formKey = GlobalKey<FormState>();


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
                child: Form(
                  key: _formKey,
                  child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const SizedBox(height: 5),

                    const Text(
                      'ADDRESS LINE 1*',
                      style: TextStyle(
                        fontSize: 14.0,
                        fontWeight: FontWeight.normal,
                      ),
                    ),

                    const SizedBox(height: 5),

                    CustomFormField(
                      controller: add1Controller,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter your address';
                        }
                        return null;
                      },
                      hintText: 'ENTER HOUSE NUMBER/NAME & STREET', 
                      obscureText: false
                    ),

                    const SizedBox(height: 15),

                    const Text(
                      'ADDRESS LINE 2*',
                      style: TextStyle(
                        fontSize: 14.0,
                        fontWeight: FontWeight.normal,
                      ),
                    ),

                    const SizedBox(height: 5),

                    CustomFormField(
                      controller: add2Controller, 
                      validator: (value) {
                        return null;
                      },
                      hintText: 'ENTER HOUSE NUMBER/NAME & STREET', 
                      obscureText: false
                    ),

                    const SizedBox(height: 15),

                    const Text(
                      'CITY*',
                      style: TextStyle(
                        fontSize: 14.0,
                        fontWeight: FontWeight.normal,
                      ),
                    ),

                    const SizedBox(height: 5),

                    CustomFormField(
                      controller: cityController,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter your city';
                        }
                        return null;
                      }, 
                      hintText: 'ENTER CITY', 
                      obscureText: false
                    ),

                    const SizedBox(height: 15),

                    const Text(
                      'PROVINCE*',
                      style: TextStyle(
                        fontSize: 14.0,
                        fontWeight: FontWeight.normal,
                      ),
                    ),

                    const SizedBox(height: 5),

                    CustomFormField(
                      controller: provinceController , 
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter your province';
                        }
                        return null;
                      },
                      hintText: 'ENTER PROVINCE', 
                      obscureText: false
                    ),

                    const SizedBox(height: 15),

                    const Text(
                      'ZIP CODE*',
                      style: TextStyle(
                        fontSize: 14.0,
                        fontWeight: FontWeight.normal,
                      ),
                    ),

                    const SizedBox(height: 5),

                    CustomFormField(
                      controller: zipCodeController,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter your zipcode';
                        }
                        return null;
                      }, 
                      hintText: 'ENTER ZIP CODE', 
                      obscureText: false
                    ),

                    const SizedBox(height: 15),

                    const Text(
                      'CONTACT NUMBER*',   //should accept numbers only and 11 digits only
                      style: TextStyle(
                        fontSize: 14.0,
                        fontWeight: FontWeight.normal,
                      ),
                    ),

                    const SizedBox(height: 5),

                    CustomFormField(
                      controller: numberController , 
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter your contact number';
                        }
                        return null;
                      },
                      hintText: 'ENTER CONTACT NUMBER', 
                      obscureText: false
                    ),

                    const SizedBox(height: 20),

                    CustomButton(
                      
                      onTap: () {
                        if (_formKey.currentState!.validate()) {
                          Donation temp = Donation(
                            source: widget.donationInfo['source'],
                            target: widget.donationInfo['target'],
                            category: List<String>.from(widget.donationInfo['category']),
                            mode: widget.donationInfo['mode'],
                            weight: widget.donationInfo['weight'],
                            photo: widget.donationInfo['photo'],
                            date: DateTime.parse(widget.donationInfo['date']),
                            status: 'pending',
                            pickUp: [add1Controller.text, add2Controller.text, cityController.text, provinceController.text, zipCodeController.text, numberController.text],
                          );

                          var donationProvider = context.read<DonationProvider>();
                          donationProvider.addDonation(temp);

                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(builder: (context) => const DonationSuccess()),
                          );
                        }
                      },
                      text: "NEXT"
                    ),
                    
                    //const SizedBox(height: 200),
                
                  ],
                ),
                )
              ),
            ),
          );
        },
      ),
    );
  }
}

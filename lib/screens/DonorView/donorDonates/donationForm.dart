import 'package:cmsc_23_project/components/buttons.dart';
import 'package:cmsc_23_project/components/formField.dart';
import 'package:cmsc_23_project/screens/DonorView/donorDonates/donationSuccess.dart';
import 'package:cmsc_23_project/screens/DonorView/donorDonates/qrPage.dart';
import 'package:cmsc_23_project/providers/storage_provider.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import 'dart:io';
import 'dart:convert';

class DonationForm extends StatefulWidget {
  final void Function(String, Map<String, dynamic>) onNext;
  final String? orgID;
  final String? userID;

  const DonationForm({required this.onNext, super.key, required this.orgID, required this.userID});

  @override
  State<DonationForm> createState() => _DonationFormState();
}

class _DonationFormState extends State<DonationForm> {
  final Set<String> selectedItems = {};
  final List<String> donationInfo = [];
  File? _imageFile;
  String? _selectedTransportService;

  final _formKey = GlobalKey<FormState>();
  final otherDonationController = TextEditingController();
  final weightController = TextEditingController();

  Future<void> _uploadImage() async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(
      source: ImageSource.camera,
      imageQuality: 50 // You can change this to ImageSource.camera to use the device camera
    );

    if (pickedFile != null) {
      setState(() {
        _imageFile = File(pickedFile.path);
      });
    } else {
      print('No image selected.');
    }
  }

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
            color: Colors.white,
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const SizedBox(width: 5),


                    const Text(
                      'Donation Item*',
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


                    const SizedBox(height: 15),

                    //checkbox
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        donationIcon(
                          icon: Icons.fastfood,
                          label: 'Food',
                          isSelected: selectedItems.contains('Food'),
                          onTap: () {
                            setState(() {
                              toggleSelection('Food');
                            });
                          },
                        ),
                        donationIcon(
                          icon: Icons.checkroom,
                          label: 'Clothes',
                          isSelected: selectedItems.contains('Clothes'),
                          onTap: () {
                            setState(() {
                              toggleSelection('Clothes');
                            });
                          },
                        ),
                        donationIcon(
                          icon: Icons.payments,
                          label: 'Cash',
                          isSelected: selectedItems.contains('Cash'),
                          onTap: () {
                            setState(() {
                              toggleSelection('Cash');
                            });
                          },
                        ),
                        donationIcon(
                          icon: Icons.medical_services,
                          label: 'Necessities',
                          isSelected: selectedItems.contains('Necessities'),
                          onTap: () {
                            setState(() {
                              toggleSelection('Necessities');
                            });
                          },
                        ),
                      ],
                    ),

                    const SizedBox(height: 10),

                    const Padding(
                      padding: EdgeInsets.fromLTRB(0, 0, 0, 0),
                      child: Text(
                        'others (if cash please specify amount):',
                        style: TextStyle(
                          color: Color(0xFF3D3B40),
                          fontSize: 12,
                          fontWeight: FontWeight.normal,
                        ),
                      ),
                    ),

                    const SizedBox(height: 10),

                    Form(
                      key: _formKey,
                      child: Column(
                        children: [
                          CustomFormField(
                            controller: otherDonationController,
                            validator: (value) {
                              return null;
                            },
                            hintText: 'Specify the amount you want to donate',
                            obscureText: false,
                          ),
                          const SizedBox(height: 20),
                          Row(
                            children: [
                              const Text(
                                'Weight:*',
                                style: TextStyle(
                                  fontSize: 20.0,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Expanded(
                                child: CustomFormField(
                                  controller: weightController,
                                  
                                  validator: (value) {
                                    if(selectedItems.length == 1 && selectedItems.contains('Cash')){
                                      return null;
                                    }

                                    if (value == null || value.isEmpty) {
                                      return 'Please enter the total weight of your donation';
                                    }
                                    
                                    return null;
                                  },
                                  hintText: 'Enter weight in kg/lbs',
                                  obscureText: false,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),
                    const Text(
                      'Please upload photo of items to donate',
                      style: TextStyle(
                        fontSize: 12.0,
                        fontWeight: FontWeight.normal,
                      ),
                    ),
                    const SizedBox(height: 5),
                    GestureDetector(
                      onTap: _uploadImage,
                      child: SizedBox(
                        width: double.infinity,
                        child: Container(
                          decoration: BoxDecoration(
                            color: Colors.grey[200],
                            borderRadius: BorderRadius.circular(10.0),
                          ),
                          padding: const EdgeInsets.all(10.0),
                          child: const Center(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Icon(Icons.camera_alt),
                                SizedBox(height: 2),
                                Text('Take Photo'),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 20),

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

                    const SizedBox(height: 20),
                    CustomButton(
                      onTap: () async {
                        if (_formKey.currentState!.validate()) {
                          if (selectedItems.isEmpty) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('Please select at least one donation item'),
                                duration: Duration(seconds: 4),
                              ),
                            );
                            return;
                          }
                          
                          if (selectedItems.contains('Cash') && otherDonationController.text.isEmpty) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('Please specify the amount you want to donate for cash'),
                                duration: Duration(seconds: 4),
                              ),
                            );
                            return;
                          }

                          if(_selectedTransportService == null){
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('Please select a transport service'),
                                duration: Duration(seconds: 4),
                              ),
                            );
                            return;
                          }

                          _formKey.currentState?.save();
                          String? donationPhoto;
                          if (_imageFile != null) {
                            donationPhoto = await context
                                .read<StorageProvider>()
                                .addDonationImage(_imageFile!);
                          }
                          Map<String, dynamic> donationInfo = {
                            'target': widget.orgID,
                            'source': widget.userID,
                            'weight': selectedItems.length == 1 && selectedItems.contains('Cash')
                                ? null
                                : weightController.text.isEmpty
                                    ? null
                                    : int.tryParse(weightController.text),
                            'photo': donationPhoto,
                            'category': [
                              selectedItems.join(','),
                              otherDonationController.text,
                            ],
                            'mode': _selectedTransportService,
                          };
                          widget.onNext('dateTime', donationInfo);
                        }
                      },
                      text: 'NEXT',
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

  void toggleSelection(String item) {
    if (selectedItems.contains(item)) {
      selectedItems.remove(item);
    } else {
      selectedItems.add(item);
    }
  }

  Widget donationIcon({
    required IconData icon,
    required String label,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Material(
            child: Ink(
              decoration: ShapeDecoration(
                color: isSelected ? const Color(0xFF23BE61) : const Color(0xFFC7C8CC),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10.0),
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.all(5),
                child: Icon(
                  icon,
                  color: const Color(0xFFFFFFFF),
                  size: 70.0,
                ),
              ),
            ),
          ),
          const SizedBox(height: 5.0),
          Text(
            label,
            style: TextStyle(
              fontSize: 15,
              color: isSelected ? const Color(0xFF23BE61) : Colors.grey,
            ),
          ),
        ],
      ),
    );
  }
}

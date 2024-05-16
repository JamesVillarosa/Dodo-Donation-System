import 'package:cmsc_23_project/components/formField.dart';
import 'package:flutter/material.dart';
import 'package:group_button/group_button.dart';

class DonationForm extends StatefulWidget {
  const DonationForm({super.key});

  @override
  State<DonationForm> createState() => _DonationFormState();
}

class _DonationFormState extends State<DonationForm> {

  // initialization of empty set where the selected item to donate will be stored
  final Set<String> selectedItems = {};

  final otherDonationController = TextEditingController();
  final weightController = TextEditingController();
  String? _selectedTransportService; // value of selected transport service will be stored here

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: ClipRRect(
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(30.0),
          topRight: Radius.circular(30.0),
        ),
        child: Container(
          color: Colors.white,
          height: MediaQuery.of(context).size.height - 300,
          child: Column(
            children: [
              Container(
                color: Colors.white,
                width: 900,
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(width: 5),
      
                    const Text(
                      'Donation Item*', // check box and should be required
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
      
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        donationIcon(
                          icon: Icons.fastfood,
                          label: 'Food',
                          isSelected: selectedItems.contains('Food'),
                          onTap: () {
                            setState(() {
                              toggleSelection('Food'); // add food to set if toggled
                            });
                          },
                        ),
                        
                        donationIcon(
                          icon: Icons.checkroom,
                          label: 'Clothes',
                          isSelected: selectedItems.contains('Clothes'),
                          onTap: () { // toggle the "checkbox" as selected
                            setState(() {
                              toggleSelection('Clothes'); // add clothes to set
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
                      padding: EdgeInsets.fromLTRB(15,0,0,0),
                      child: Text(
                        'others (please specify):',
                        style: TextStyle(
                          color: Color(0xFF3D3B40),
                          fontSize: 12,
                          fontWeight: FontWeight.normal,
                        ),
                      ),
                    ),
      
                    const SizedBox(height: 10),
      
                    CustomFormField(
                      controller: otherDonationController , 
                      hintText: 'Specify what you want to donate', 
                      obscureText: false
                    ),
      
                    const SizedBox(height: 20),
      
                    const Text(
                      'Transport Service:*', // check box and should be required
                      style: TextStyle(
                        fontSize: 20.0,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
      
                    const SizedBox(height: 5),
      
                    DropdownButtonFormField( 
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
                          _selectedTransportService = newValue; // update selected value
                        });
                      },
                      decoration: InputDecoration(
                        contentPadding: const EdgeInsets.symmetric(vertical: 5.0, horizontal: 10.0),
                        enabledBorder: OutlineInputBorder(
                          borderSide: const BorderSide(color: Color(0xFF23BE61)),
                          borderRadius: BorderRadius.circular(10.0),
                        ),
                        focusedBorder: const OutlineInputBorder(
                          borderSide: BorderSide(color:Color(0xFF23BE61)),
                        ),
                        fillColor: const Color(0xFFFFFFFF),
                        filled: true,
                      ),
                    ),
      
                    const SizedBox(height: 20),
      
                    Row(
                      children: [
                        const Text(
                          'Weight:*', // should be required
                          style: TextStyle(
                            fontSize: 20.0,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
      
                        Expanded(
                          child: CustomFormField(
                            controller: weightController , 
                            hintText: 'Enter weight in kg/lbs', 
                            obscureText: false
                          ),
                        ),
                      ],
                    ),
      
                    const SizedBox(height: 20),
      
                    const Text(
                      'Photo of items to donate', // check box and should be required
                      style: TextStyle(
                        fontSize: 12.0,
                        fontWeight: FontWeight.normal,
                      ),
                    ),
      
                    const SizedBox(height: 5),
      
                    SizedBox(
                      width: double.infinity,
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.grey[200],
                          borderRadius: BorderRadius.circular(10.0),
                        ),
                        padding: const EdgeInsets.all(10.0),
                        child: Center(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Icon(Icons.camera_alt),
                              SizedBox(height: 2),
                              Text('Upload/Take Photo'),
                            ],
                          ),
                        ),
                      ),
                    ),
      
      
      
      
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // add the toggled donation item to the list
  void toggleSelection(String item) {
    if (selectedItems.contains(item)) { // checks if item is on the set
      selectedItems.remove(item); // if "checkbox" unselected it remove the item from the list
    } else {
      selectedItems.add(item);
    }
  }

  //make shift checkbox for items to donate
 Widget donationIcon({
  required IconData icon,
  required String label,
  required bool isSelected,
  required void Function() onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Material(
            child: Ink(
              decoration: ShapeDecoration(
                color: isSelected ? const Color(0xFF23BE61) : const Color(0xFFC7C8CC), // change background color based on selection
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10.0),
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.all(5),
                child: Icon(
                  icon,
                  color:const Color(0xFFFFFFFF),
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
              color: isSelected ? const Color(0xFF23BE61) : Colors.grey, //change  text color
            ),
          ),
        ],
      ),
    );
  }

}

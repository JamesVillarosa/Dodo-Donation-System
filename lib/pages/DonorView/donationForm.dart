import 'package:cmsc_23_project/components/formField.dart';
import 'package:flutter/material.dart';

class DonationForm extends StatefulWidget {
  const DonationForm({super.key});

  @override
  State<DonationForm> createState() => _DonationFormState();
}

class _DonationFormState extends State<DonationForm> {
  bool checkboxFood = false;
  bool checkboxClothes = false;
  bool checkboxCash = false;
  bool checkboxNecessities = false;
   final otherDonationController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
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
                        isSelected: checkboxFood,
                        onTap: () {
                          setState(() {
                            checkboxFood = !checkboxFood;
                          });
                        },
                      ),
                      
                      donationIcon(
                        icon: Icons.checkroom,
                        label: 'Clothes',
                        isSelected: checkboxClothes,
                        onTap: () {
                          setState(() {
                            checkboxClothes = !checkboxClothes;
                          });
                        },
                      ),

                      donationIcon(
                        icon: Icons.payments,
                        label: 'Cash',
                        isSelected: checkboxCash,
                        onTap: () {
                          setState(() {
                            checkboxCash = !checkboxCash;
                          });
                        },
                      ),

                      donationIcon(
                        icon: Icons.medical_services,
                        label: 'Necessities',
                        isSelected: checkboxNecessities,
                        onTap: () {
                          setState(() {
                            checkboxNecessities = !checkboxNecessities;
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

                  const SizedBox(height: 15),

                  const Row(children: [
                    Text(
                    'Transport Service:*', // check box and should be required
                    style: TextStyle(
                      fontSize: 20.0,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  ],)
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  //checkbox for items to donate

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
          Padding(
            padding: const EdgeInsets.fromLTRB(0, 0, 0, 0),
            child: Material(//wrapped with material para mag render yung bg
              child: Ink( // background of the icons
                decoration: ShapeDecoration(
                  color: const Color(0xFFC7C8CC),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10.0),
                  ),
                ),

                child: Padding(
                  padding: const EdgeInsets.all(5),
                  child: Icon(
                    icon, //accepts icon param
                    color: isSelected ? const Color(0xFF44CD7B) : const Color(0xFFFFFFFF),
                    size: 70.0,
                  ),
                ),

              ),
            ),
          ),
          const SizedBox(height: 5.0),
          Text(label, // accept text param
          style: TextStyle(
              fontSize: 15,
              color: isSelected ? Colors.green : Colors.grey,
          ),),
        ],
      ),
    );
  }
}

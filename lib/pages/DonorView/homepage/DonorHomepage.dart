import 'package:flutter/material.dart';
import 'package:cmsc_23_project/pages/DonorView/homepage/donation_status/donationStatus.dart';

class DonorHome extends StatefulWidget {
  const DonorHome({Key? key}) : super(key: key);

  @override
  State<DonorHome> createState() => _DonorHomeState();
}

class _DonorHomeState extends State<DonorHome> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF23BE61),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 70),
            Padding(
              padding: const EdgeInsets.fromLTRB(25, 0, 0, 0),
              child: Text(
                'Welcome',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 50,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(25, 0, 0, 0),
              child: Text(
                'Org Acronym!',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 40,
                ),
              ),
            ),
            const SizedBox(height: 30),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 25.0),
              child: Row(
                children: [
                  Spacer(),
                  TextButton(
                    onPressed: () {
                      _showAddDonationDriveDialog(context);
                    },
                    child: Row(
                      children: const [
                        Text(
                          'Add',
                          style: TextStyle(
                            color: Color.fromARGB(255, 244, 244, 244),
                            fontWeight: FontWeight.bold,
                            fontSize: 20,
                          ),
                        ),
                        SizedBox(width: 5),
                        Icon(
                          Icons.add,
                          color: Colors.white,
                          size:30,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(10, 0, 0, 0),
              child: Column(
                children: [
                  Row(
                    children: [
                      DonationCard(),
                      const SizedBox(width: 13),
                      DonationCard(),
                    ],
                  ),
                  const SizedBox(height: 13),
                  Row(
                    children: [
                      DonationCard(),
                      const SizedBox(width: 13),
                      DonationCard(),
                    ],
                  ),
                  const SizedBox(height: 13),
                  Row(
                    children: [
                      DonationCard(),
                      const SizedBox(width: 13),
                      DonationCard(),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 95),
          ],
        ),
      ),
    );
  }

  void _showAddDonationDriveDialog(BuildContext context) {
    bool _isSwitched = false;
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Center(
          child: Container(
            width: 3000,
            height: 4000,
            child: AlertDialog(
              title: Text(
                "Donation Drive",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                ),
              ),
              content: Container(
                constraints: BoxConstraints(maxWidth: 300, maxHeight: 400),
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      TextFormField(
                        decoration: InputDecoration(labelText: "Donation Drive Name"),
                      ),
                      SizedBox(height: 10),
                      TextFormField(
                        decoration: InputDecoration(labelText: "Donation Drive Description"),
                        maxLines: null,
                      ),
                      SizedBox(height: 10),
                      Row(
                        children: [
                          Text("Donation Drive Status"),
                          Spacer(),
                          Switch(
                            value: _isSwitched,
                            onChanged: (value) 
                            {
                              setState(() {
                                _isSwitched = value;
                              });
                            },
                            activeColor: Colors.green,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              actions: <Widget>[
                TextButton(
                  onPressed: () {
                    Navigator.of(context).pop();
                  },
                  child: Text('Cancel'),
                ),
                ElevatedButton(
                  onPressed: () {
                    // Save functionality
                    Navigator.of(context).pop();
                  },
                  style: ElevatedButton.styleFrom(
                    foregroundColor: Colors.white, backgroundColor: Colors.green, // Set text color to white
                  ),
                  child: Text('Save'),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class DonationCard extends StatefulWidget {
  const DonationCard({Key? key}) : super(key: key);

  @override
  _DonationCardState createState() => _DonationCardState();
}

class _DonationCardState extends State<DonationCard> {
  bool _isSwitched = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const DonationStatusPage()),
        );
      },
      child: SizedBox(
        width: 180,
        child: Card(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Donation Name',
                  style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 5),
                const Text(
                  'Lorem ipsum dolor sit amet, consectetur adipiscing elit.',
                  style: TextStyle(fontSize: 12),
                ),
                const SizedBox(height: 10),
                const Text(
                  '4 Donors',
                  style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: Color(0xFF23BE61)),
                ),
                const SizedBox(height: 5),
                Row(
                  children: [
                    Switch(
                      value: _isSwitched,
                      onChanged: (value) {
                        setState(() {
                          _isSwitched = value;
                        });
                      },
                      activeColor: Colors.green,
                    ),
                    const SizedBox(width: 20),
                    IconButton(
                      onPressed: () {
                        // Implement delete functionality here
                      },
                      icon: Icon(
                        Icons.delete,
                        color: Colors.red,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

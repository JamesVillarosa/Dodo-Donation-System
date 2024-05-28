import 'package:cmsc_23_project/components/donor_navbar.dart';
import 'package:cmsc_23_project/screens/DonorView/homepage/affiliated_donations/affiliatedDonation.dart';
import 'package:cmsc_23_project/screens/DonorView/homepage/donations.dart';
import 'package:cmsc_23_project/screens/DonorView/homepage/donation_status/donationStatus.dart';
import 'package:cmsc_23_project/providers/user_auth_provider.dart';
import 'package:cmsc_23_project/screens/DonorView/donor_profile.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:cmsc_23_project/providers/user_provider.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cmsc_23_project/models/user_model.dart';


class DonorHome extends StatefulWidget {
  const DonorHome({super.key});

  @override
  State<DonorHome> createState() => _DonorHomeState();
}

class _DonorHomeState extends State<DonorHome> {

  @override
  Widget build(BuildContext context) {
    final userInfo = Provider.of<UserProvider>(context);
    final userStream = userInfo.users;

    return Scaffold(
      backgroundColor: const Color(0xFF23BE61),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 70),
            
            Consumer<UserAuthProvider>(
              builder: (context, userProvider, _) {
                final currentUser = userProvider.currentUser;

                return FutureBuilder<DocumentSnapshot>(
                  future: context
                    .watch<UserProvider>()
                    .fetchUserInfo(currentUser!.email),
                  builder: (context, AsyncSnapshot<DocumentSnapshot> snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return Center(child: CircularProgressIndicator());
                    }
                    if (snapshot.hasError) {
                      return Text('Error: ${snapshot.error}');
                    }
                    if (!snapshot.hasData || !snapshot.data!.exists) {
                      return Text('User not found');
                    }

                    // Access the user data
                    final userData = snapshot.data!.data();
                    // Ensure the user data includes a 'firstName' field
                    if (userData == null || !(userData as Map<String, dynamic>).containsKey('firstName')) {
                      return Text('User not found');
                    }

                    // Create the user object
                    final AppUser user = AppUser.fromJson(Map<String, dynamic>.from(userData as Map<String, dynamic>)
                    ..addAll({'id': snapshot.data!.id}));

                    return Padding(
                      padding: const EdgeInsets.fromLTRB(25, 0, 0, 0),
                      child: Text(
                        'Hi, ${user.firstName}!',
                        style: TextStyle(
                          color: Color(0xFFFFFFFF),
                          fontWeight: FontWeight.bold,
                          fontSize: 50,
                        ),
                      ),
                    );
                  },
                );
              },
            ),

            const Padding(
              padding: EdgeInsets.fromLTRB(25, 0, 25, 0),
              child: Text(
                'Welcome to the App Name!',
                style: TextStyle(
                  color: Color(0xFFFFFFFF),
                  fontStyle: FontStyle.italic,
                ),
              ),
            ),
      
            const SizedBox(height: 30),
      
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 25.0),
              child: Row(
                children: [
                  SizedBox(width: 5),
                  Text(
                    'Shortcuts',
                    style: TextStyle(
                      color: Color(0xFF3D3B40),
                      fontWeight: FontWeight.bold
                    ),
                  ),

                  SizedBox(width: 200),

                  Text(
                    'See all',
                    style: TextStyle(
                      color: Color(0xFF3D3B40),
                      fontWeight: FontWeight.bold
                    ),
                  ),

                  Icon(
                    Icons.navigate_next,
                  ),
                ],
              ),
            ),
      
            // Cards for shortcuts
            // no backend needed here hehe
            Padding(
              padding: const EdgeInsets.fromLTRB(25, 0, 25, 0),
              child: SizedBox(
                height: 103,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: [

                    //card for donation status
                    GestureDetector(
                      onTap: () {
                        // navigate to other page when donor status is clicked
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => const DonorNavigationPage(pageIndex: 1)),
                        );
                      },
                      child: Card(
                        child: Padding(
                          padding: const EdgeInsets.all(20.0), // Padding around the Card content
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start, // Align children at the start (top)
                            children: [
                              Ink(
                                decoration: ShapeDecoration(
                                  color: const Color(0xFF44CD7B),
                                  shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(20.0),
                                  ),
                                  
                                ),
                                child: const Padding(
                                  padding: EdgeInsets.symmetric(horizontal: 10), // Padding inside the Ink widget
                                  child: Center(
                                    child: Icon(
                             
                                      Icons.pending_actions,
                      
                                      color: Colors.white,
                                      size: 30.0,
                                    ),
                                  ),
                                ),
                              ),
                      
                              const SizedBox(width: 12.0), // Space between the icon and the text
                              
                              const Column(
                                crossAxisAlignment: CrossAxisAlignment.start, // Align text to the start (left)
                                children: [
                                  Text('Donation', style: TextStyle(fontSize: 20.0, fontWeight: FontWeight.bold)), // First line of text
                                  Text('Status', style: TextStyle(fontSize: 18.0, fontWeight: FontWeight.bold)), // Second line of text
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(width: 5),
              
                    //card for affiliated donation
                    GestureDetector(
                      onTap: () {
                        // navigate to other page when donor status is clicked
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => const AfflliatedDonation()),
                        );
                      },
                      child: Card(
                        child: Padding(
                          padding: const EdgeInsets.all(20.0), // Padding around the Card content
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start, // Align children at the start (top)
                            children: [
                              Ink(
                                decoration: ShapeDecoration(
                                  color: const Color(0xFF44CD7B),
                                  shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(20.0),
                                  ),
                                  
                                ),
                                child: const Padding(
                                  padding: EdgeInsets.symmetric(horizontal: 10), // Padding inside the Ink widget
                                  child: Center(
                                    child: Icon(
                             
                                      Icons.stream,
                      
                                      color: Colors.white,
                                      size: 30.0,
                                    ),
                                  ),
                                ),
                              ),
                      
                              const SizedBox(width: 12.0), // Space between the icon and the text
                              
                              const Column(
                                crossAxisAlignment: CrossAxisAlignment.start, // Align text to the start (left)
                                children: [
                                  Text('Affiliated', style: TextStyle(fontSize: 20.0, fontWeight: FontWeight.bold)), // First line of text
                                  Text('Donation', style: TextStyle(fontSize: 18.0, fontWeight: FontWeight.bold)), // Second line of text
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
      
                    const SizedBox(width: 5),
              
                    //card for profile
                    GestureDetector(
                      onTap: () {
                        // navigate to other page when donor status is clicked
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => const DonorNavigationPage(pageIndex: 2)),
                        );
                      },
                      child: Card(
                        child: Padding(
                          padding: const EdgeInsets.all(20.0), // Padding around the Card content
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start, // Align children at the start (top)
                            children: [
                              Ink(
                                decoration: ShapeDecoration(
                                  color: const Color(0xFF44CD7B),
                                  shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(20.0),
                                  ),
                                  
                                ),
                                child: const Padding(
                                  padding: EdgeInsets.symmetric(horizontal: 10), // Padding inside the Ink widget
                                  child: Center(
                                    child: Icon(
                             
                                      Icons.person,
                      
                                      color: Colors.white,
                                      size: 30.0,
                                    ),
                                  ),
                                ),
                              ),
                      
                              const SizedBox(width: 12.0), // Space between the icon and the text
                              
                              const Column(
                                crossAxisAlignment: CrossAxisAlignment.start, // Align text to the start (left)
                                children: [
                                  Text('Account', style: TextStyle(fontSize: 20.0, fontWeight: FontWeight.bold)), // First line of text
                                  Text('Profile', style: TextStyle(fontSize: 18.0, fontWeight: FontWeight.bold)), // Second line of text
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),


            const SizedBox(height: 20),

            // Call for donation drive list
            SizedBox(
              height: MediaQuery.of(context).size.height - 300, // Adjust the height as needed
              child: const Donation(),
            ),
          ],
        ),
      ),
    );
  }
}
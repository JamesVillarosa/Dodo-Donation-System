import 'package:cmsc_23_project/components/back_arrow.dart';
import 'package:cmsc_23_project/components/navbar.dart';
import 'package:cmsc_23_project/screens/DonorView/donorDonates/addressForm.dart';
import 'package:cmsc_23_project/screens/DonorView/donorDonates/dateTimeTransport.dart';
import 'package:cmsc_23_project/screens/DonorView/donorDonates/donationForm.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:cmsc_23_project/providers/organization_provider.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class DonorDonate extends StatefulWidget {
  final String? id;
  const DonorDonate({super.key, this.id});

  @override
  State<DonorDonate> createState() => _DonorDonateState();
}

class _DonorDonateState extends State<DonorDonate> {
  
  void initState() {
    super.initState();
    Provider.of<OrganizationProvider>(context, listen: false).fetchOrganizations();
  }

  //form == dontionForm
  String _currentView = 'form'; // //current view is always at the form

  void _navigateTo(String view) {
    setState(() {
      _currentView = view;    // sett the current view
    });
  }

  Widget _getCurrentView(String organizationName) {
    switch (_currentView) {
      case 'dateTime':
        return DateAndTime(onNext: _navigateTo);
      case 'pickUp':   
        return FormAddress(onNext: _navigateTo);     // if user chooses pick-up, this should appear when next is clicked
      // case 'dropOff':
      //   return DateAndTime(onNext: _navigateTo); // otherwise this directed
      case 'form':    // form == donationForm (items to donate etc.)
      default:
        return DonationForm(onNext: _navigateTo, name: organizationName);
    }
  }

  @override
  Widget build(BuildContext context) {
    final _organizationProvider = Provider.of<OrganizationProvider>(context);
    final organizationStream = _organizationProvider.organizations;

    return Scaffold(
      backgroundColor: const Color(0xFF23BE61),
      body: SingleChildScrollView(
        child: StreamBuilder<QuerySnapshot>(
          stream: organizationStream,
          builder: (context, snapshot) {
            if (!snapshot.hasData) {
              return Center(
                child: CircularProgressIndicator(),
              );
            }
            final organizations = snapshot.data!.docs;
            final organization = organizations.firstWhere(
              (org) => org.id == widget.id
            ) as QueryDocumentSnapshot<Object?>?;

            if (organization == null) {
              return Center(
                child: Text('Organization not found'),
              );
            }

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 80),
                const BackArrow(pageToNavigate: NavigationPage()),
                const SizedBox(height: 20),
                Padding(
                  padding: const EdgeInsets.fromLTRB(25, 0, 0, 0),
                  child: Text(
                    organization['name'].toString(),
                    style: TextStyle(
                      color: Color(0xFFFFFFFF),
                      fontWeight: FontWeight.bold,
                      fontSize: 40,
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(25, 0, 25, 0),
                  child: Text(
                    'Donation drive description',
                    style: TextStyle(
                      color: Color(0xFFFFFFFF),
                      fontStyle: FontStyle.italic,
                      fontSize: 15,
                    ),
                  ),
                ),
                const SizedBox(height: 30),
                SizedBox(
                  height: MediaQuery.of(context).size.height - 300,
                  child: _getCurrentView(organization['name'].toString()),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

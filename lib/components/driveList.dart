import 'package:flutter/material.dart';

class DonationList extends StatefulWidget {
  const DonationList({super.key, required this.donationTitle, required this.donationSubtitle});

  final String donationTitle;
  final String donationSubtitle;

  @override
  State<DonationList> createState() => _DonationListState();
}

class _DonationListState extends State<DonationList> {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        width: 355,
        decoration: BoxDecoration(
          color: const Color(0xFF44CD7B),
          borderRadius: BorderRadius.circular(16),
        ),
        child: ListTile(
          leading: const Material(
            shape: CircleBorder(),
            color: Color(0xFFFFFFFF),
            child: Padding(
              padding: EdgeInsets.all(10.0), // Adjust the padding as needed
              child: Icon(
                Icons.move_to_inbox_outlined,
                size: 40,
                color: Colors.black, // Set icon color to black
              ),
            ),
          ),
          title: Text(
            widget.donationTitle,     // get the donation title
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          subtitle: Text(
            widget.donationSubtitle,    // get the donation subtitle
            style: const TextStyle(
              color: Color.fromARGB(255, 0, 0, 0),
              fontSize: 14,
              fontWeight: FontWeight.w500,
              fontStyle: FontStyle.normal,
            ),
          ),
        ),
      ),
    );
  }
}

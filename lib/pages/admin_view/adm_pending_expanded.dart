import 'package:cmsc_23_project/models/organization.dart';
import 'package:flutter/material.dart';

class PendingOrganization extends StatefulWidget {
  final Organization pendingOrg;

  const PendingOrganization({super.key, required this.pendingOrg});

  @override
  State<PendingOrganization> createState() => _PendingOrganizationState();
}

class _PendingOrganizationState extends State<PendingOrganization> {
  @override
  Widget build(BuildContext context) {
    Organization organization = widget.pendingOrg;

    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15.0)),
      backgroundColor: const Color(0xFFFFFFFF),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ListTile(
            shape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(15.0),
                topRight: Radius.circular(15.0),
              ),
            ),
            tileColor: const Color(0xFF44CD7B),
            title: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Expanded(
                  flex: 10,
                  child: Padding(
                    padding: EdgeInsets.only(left: 20),
                    child: Text(
                      "PENDING ACCOUNT",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Color(0xFFFFFFFF),
                        fontSize: 20,
                        fontWeight: FontWeight.normal,
                      ),
                    ),
                  ),
                ),
                Expanded(
                  flex: 1,
                  child: IconButton(
                    icon: const Icon(Icons.close, color: Colors.white),
                    onPressed: () {
                      Navigator.of(context).pop();
                    },
                  ),
                )
              ],
            ),
          ),

          // Body
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  textAlign: TextAlign.center,
                  organization.name,
                  style: const TextStyle(
                    color: Color(0xFF252525),
                    fontSize: 24,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    children: [
                      // Email
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Row(
                            children: [
                              Icon(
                                Icons.email_rounded,
                                size: 18,
                                color: Color(0xFF252525),
                              ),
                              Text(
                                ": ",
                                style: TextStyle(
                                    color: Color(0xFF252525), fontSize: 15),
                              ),
                            ],
                          ),
                          Text(
                            organization.email,
                            style: const TextStyle(
                                color: Color(0xFF252525), fontSize: 15),
                          )
                        ],
                      ),

                      // Contact
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Row(
                            children: [
                              Icon(
                                Icons.phone,
                                size: 18,
                                color: Color(0xFF252525),
                              ),
                              Text(
                                ": ",
                                style: TextStyle(
                                    color: Color(0xFF252525), fontSize: 15),
                              ),
                            ],
                          ),
                          Text(
                            organization.contact,
                            style: const TextStyle(
                                color: Color(0xFF252525), fontSize: 15),
                          )
                        ],
                      ),

                      // Address
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Row(
                            children: [
                              Icon(
                                Icons.map_rounded,
                                size: 18,
                                color: Color(0xFF252525),
                              ),
                              Text(
                                ": ",
                                style: TextStyle(
                                    color: Color(0xFF252525), fontSize: 15),
                              ),
                            ],
                          ),
                          Text(
                            organization.address,
                            style: const TextStyle(
                                color: Color(0xFF252525), fontSize: 15),
                          )
                        ],
                      ),
                      const SizedBox(height: 30),
                      Image.asset(organization.proofImage),
                      const SizedBox(height: 10),
                    ],
                  ),
                )
              ],
            ),
          ),

          // ACCEPT or REJECT buttons
          ListTile(
            minVerticalPadding: 0,
            visualDensity: const VisualDensity(vertical: -3),
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 0, vertical: 0),
            shape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(15.0),
                bottomRight: Radius.circular(15.0),
              ),
            ),
            tileColor: const Color(0xFF44CD7B),
            title: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // Reject
                Expanded(
                  flex: 1,
                  child: GestureDetector(
                    onTap: () {
                      // Handle reject action
                    },
                    child: Container(
                      width: double.infinity,
                      decoration: const BoxDecoration(
                        color: Color.fromARGB(255, 201, 47,
                            47), // Set the background color to red for reject
                        borderRadius: BorderRadius.only(
                            bottomLeft:
                                Radius.circular(15.0)), // Set the border radius
                      ),
                      padding: const EdgeInsets.all(12.0),
                      child: const Text(
                        "Reject",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ),
                // Accept
                Expanded(
                  flex: 1,
                  child: GestureDetector(
                    onTap: () {
                      // Handle reject action
                    },
                    child: Container(
                      width: double.infinity,
                      decoration: const BoxDecoration(
                        color: Color(
                            0xFF44CD7B), // Set the background color to red for reject
                        borderRadius: BorderRadius.only(
                            bottomRight:
                                Radius.circular(15.0)), // Set the border radius
                      ),
                      padding: const EdgeInsets.all(12.0),
                      child: const Text(
                        "Accept",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}


// ElevatedButton(
//                   onPressed: () {
//                     // Handle accept function
//                     Navigator.of(context).pop();
//                   },
//                   child: const Text('Accept'),
//                 ),
//                 ElevatedButton(
//                   onPressed: () {
//                     // Handle reject function
//                     Navigator.of(context).pop();
//                   },
//                   child: const Text('Reject'),
//                 ),
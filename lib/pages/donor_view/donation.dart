import 'package:flutter/material.dart';

class DonorDonate extends StatefulWidget {
  const DonorDonate({super.key});

  @override
  State<DonorDonate> createState() => _DonorDonateState();
}

class _DonorDonateState extends State<DonorDonate> {
  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Text(
        "Donate"
      ),
    );
  }
}
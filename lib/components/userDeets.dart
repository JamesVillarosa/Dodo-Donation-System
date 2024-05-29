import 'package:flutter/material.dart';

class UserDetails extends StatelessWidget {
  const UserDetails({super.key, this.text, this.array, required this.sectionName});

  final String? text;
  final String sectionName;
  final List<String>? array;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: const Color(0xFF23BE61),
        borderRadius: BorderRadius.circular(8),
      ),
      padding: const EdgeInsets.all(15),
      margin: const EdgeInsets.only(left: 20, right: 20, top: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [


          Text(sectionName,
          style: const TextStyle(
            fontSize: 15.0,
            fontWeight: FontWeight.bold,
            color: Color(0xFFEEEDEB)
          ),
          ),

          const SizedBox(height: 5),

          if (text != null)
            Text(
              text!,
              style: const TextStyle(
                fontSize: 18.0,
                color: Color(0xFFFFFFFF),
              ),
            )
          else if (array != null)
            ...array!.map(
              (item) => Text(
                item,
                style: const TextStyle(
                  fontSize: 18.0,
                  color: Color(0xFFFFFFFF),
                ),
              ),
            ),
      ],),

    );
  }
}
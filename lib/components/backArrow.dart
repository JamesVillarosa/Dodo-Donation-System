import 'package:flutter/material.dart';

class BackArrow extends StatefulWidget {
  final Widget pageToNavigate;


  //use it like this --> BackArrow(pageToNavigate: NavigationPage()),
  
  const BackArrow({
    super.key,
    required this.pageToNavigate,
  });

  @override
  State<BackArrow> createState() => _BackArrowState();
}

class _BackArrowState extends State<BackArrow> {
  bool isHovered = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => widget.pageToNavigate),
        );
      },
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 0, 0, 0),
        child: Ink(
          decoration: const ShapeDecoration(
            color: Color(0xFF151515),
            shape: CircleBorder(),
          ),
          child: const Padding(
            padding: EdgeInsets.fromLTRB(15, 10, 10, 10),
            child: Icon(
              Icons.arrow_back_ios,
              color: Colors.white,
              size: 15.0,
            ),
          ),
        ),
      ),
    );
  }
}

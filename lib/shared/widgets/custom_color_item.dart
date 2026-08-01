import 'package:flutter/material.dart';

class CustomColorItem extends StatelessWidget {
  const CustomColorItem({super.key,required this.isActive,required this.color});

  final bool isActive ;
  final Color color;


  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      backgroundColor: Colors.white,
      radius: 38,
      child: isActive ? CircleAvatar(
        radius: 34,
        backgroundColor: color,
      ): CircleAvatar(
        radius: 38,
        backgroundColor: color,
      ),
    );
  }
}

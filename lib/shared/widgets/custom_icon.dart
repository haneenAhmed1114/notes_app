import 'package:flutter/material.dart';

class CustomIcon extends StatelessWidget {
   CustomIcon({super.key,required this.icon,required this.onPressed});
IconData icon;
void Function()? onPressed;


  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    return Container(
      width: width * 0.12,
      height: width * 0.12,
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.05),
        borderRadius: BorderRadius.circular(16),
      ),
     // alignment: Alignment.center,
      child: Center(child: IconButton(icon: Icon(icon,size: 24,),onPressed:onPressed,)),
    );
  }
}

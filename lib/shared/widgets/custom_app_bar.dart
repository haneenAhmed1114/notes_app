import 'package:flutter/material.dart';
import 'package:notes_app/shared/styles/app_styles.dart';
import 'package:notes_app/shared/widgets/custom_icon.dart';

class CustomAppBar extends StatelessWidget {
   CustomAppBar({super.key,required this.title,required this.icon,this.onPressed});

  String title;
  IconData icon;
    void Function()? onPressed;

  @override
  Widget build(BuildContext context) {
    return  Row(
      children: [
         Text(title,style: AppStyles.titleAppBarStyle,),
        const Spacer(),
         CustomIcon(icon: icon,onPressed:onPressed,),
      ],
    );
  }
}

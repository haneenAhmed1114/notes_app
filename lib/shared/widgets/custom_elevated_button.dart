import 'package:flutter/material.dart';
import 'package:notes_app/shared/styles/app_colors.dart';
import 'package:notes_app/shared/styles/app_styles.dart';

class CustomElevatedButton extends StatelessWidget {
  CustomElevatedButton({super.key,required this.text,required this.onPressed});

  String text;
  void Function()? onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 60,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.focusTextFieldColor,
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8))),
        onPressed: onPressed,
        child: Text(text, style: AppStyles.titleNoteStyle,),
      ),
    );
  }
  }

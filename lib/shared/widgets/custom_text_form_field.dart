import 'package:flutter/material.dart';
import 'package:notes_app/shared/styles/app_colors.dart';
import 'package:notes_app/shared/styles/app_styles.dart';

class CustomTextFormField extends StatelessWidget {
  CustomTextFormField({super.key,
    required this.hintText,
    required this.keyboardType,
    required this.controller,
    required this.validator,
    this.onFieldSubmitted,
    required this.maxLines,
    this.onChanged,
  });

  String hintText;
  TextInputType keyboardType;
  TextEditingController controller;
  String? Function(String?)? validator;
  void Function(String)? onFieldSubmitted;
  void Function(String)? onChanged;
  int maxLines ;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      decoration: InputDecoration(
          hintText:hintText,
          hintStyle: AppStyles.subTitleNoteStyle.copyWith(color: Colors.white),
          enabledBorder:OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide(
              color: Colors.white,
            ),
          ) ,
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide(
              color: AppColors.focusTextFieldColor,
            ),
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide(
              color: Colors.white,
            ),
          )
      ),
      keyboardType: keyboardType,
      cursorColor: AppColors.focusTextFieldColor,
      controller:controller,
      validator:validator,
      onFieldSubmitted:onFieldSubmitted,
      onChanged: onChanged,
    );
  }
}
import 'dart:ui';

import 'package:flutter/material.dart';

abstract class AppStyles
{
  static TextStyle titleAppBarStyle = TextStyle(
    fontSize: 28,
    color: Colors.white,
    fontWeight: FontWeight.bold,
  );
  static TextStyle titleNoteStyle = TextStyle(
    color: Colors.black,
    fontSize: 26,
    fontFamily: 'Poppins',
  );
  static TextStyle subTitleNoteStyle = TextStyle(
    color: Colors.black.withOpacity(0.5),
    fontSize: 18,
    fontFamily:'Poppins',
  );
}
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class MyThemes {
  static ThemeData lightTheme() => ThemeData(
    primarySwatch: Colors.pink,
    fontFamily: GoogleFonts.poppins().fontFamily,
    appBarTheme: AppBarTheme(
      elevation: 1,
      backgroundColor: Colors.white,
      iconTheme: IconThemeData(color: Colors.black),
      titleTextStyle: GoogleFonts.lato(color: Colors.black, fontSize: 20),
    ),
  );

  static ThemeData darkTheme() => ThemeData(brightness: Brightness.dark);

  //colors
  static Color creamColor = Color(0xfff5f5f5);
  static Color bluishColor = Color(0xff403b58);
}

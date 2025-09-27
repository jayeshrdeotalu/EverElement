import 'package:flutter/material.dart';
import 'package:mobile_app/utlis/theme/custom_themes/text_theme.dart';

class EAppTheme{
  // adding '_' to keep constructor private
  EAppTheme._();

  // since the constructor is private, all the functions will be static
  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    fontFamily: 'Poppins',
    brightness: Brightness.light,
    primaryColor: Colors.blue,
    scaffoldBackgroundColor: Colors.white,
    textTheme: ETextTheme.lightTextTheme(),
  );
  static ThemeData darkTheme = ThemeData(
    useMaterial3: true,
    fontFamily: 'Poppins',
    brightness: Brightness.light,
    primaryColor: Colors.blue,
    scaffoldBackgroundColor: Colors.white,
    textTheme: ETextTheme.lightTextTheme(),
  );
}

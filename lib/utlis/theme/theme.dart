import 'package:flutter/material.dart';
import 'package:mobile_app/utlis/theme/custom_themes/text_theme.dart';
import 'package:mobile_app/utlis/theme/custom_themes/elevated_button_theme.dart';

class EAppTheme{
  // adding '_' to keep constructor private
  EAppTheme._();

  // since the constructor is private, all the functions will be static
  static final lightTheme = ThemeData(
    useMaterial3: true,
    fontFamily: 'Poppins',
    brightness: Brightness.light,
    primaryColor: Colors.blue,
    scaffoldBackgroundColor: Colors.white,
    textTheme: ETextTheme.lightTextTheme,
    elevatedButtonTheme:  EElevatedButtonTheme.lightElevatedButtonTheme,
  );
  static final darkTheme = ThemeData(
    useMaterial3: true,
    fontFamily: 'Poppins',
    brightness: Brightness.light,
    primaryColor: Colors.blue,
    scaffoldBackgroundColor: Colors.white,
    textTheme: ETextTheme.darkTextTheme,
    elevatedButtonTheme:   EElevatedButtonTheme.darkElevatedButtonTheme,
  );
}

import 'package:flutter/material.dart';
import 'package:mobile_app/utlis/theme/custom_themes/appbar_theme.dart';
import 'package:mobile_app/utlis/theme/custom_themes/bottom_sheet_theme.dart';
import 'package:mobile_app/utlis/theme/custom_themes/checkbox_theme.dart';
import 'package:mobile_app/utlis/theme/custom_themes/chip_theme.dart';
import 'package:mobile_app/utlis/theme/custom_themes/outlined_button_theme.dart';
import 'package:mobile_app/utlis/theme/custom_themes/text_field_theme.dart';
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
    appBarTheme: EAppBarTheme.lightAppBarTheme,
    bottomSheetTheme: EBottomSheetTheme.lightBottomSheetTheme,
    checkboxTheme: ECheckboxTheme.lightCheckboxTheme,
    chipTheme: EChipTheme.lightChipTheme,
    outlinedButtonTheme: EOutlinedButtonTheme.lightOutlinedButtonTheme,
    inputDecorationTheme:  ETextFormFieldTheme.lightInputDecorationTheme
  );
  static final darkTheme = ThemeData(
    useMaterial3: true,
    fontFamily: 'Poppins',
    brightness: Brightness.light,
    primaryColor: Colors.blue,
    scaffoldBackgroundColor: Colors.white,
    textTheme: ETextTheme.darkTextTheme,
    elevatedButtonTheme:   EElevatedButtonTheme.darkElevatedButtonTheme,
    appBarTheme: EAppBarTheme.darkAppBarTheme,
    bottomSheetTheme: EBottomSheetTheme.darkBottomSheetTheme,
    checkboxTheme: ECheckboxTheme.darkCheckboxTheme,
    chipTheme: EChipTheme.darkChipTheme,
    outlinedButtonTheme: EOutlinedButtonTheme.darkOutlinedButtonTheme,
    inputDecorationTheme:  ETextFormFieldTheme.darkInputDecorationTheme
  );
}

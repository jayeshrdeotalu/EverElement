import 'package:flutter/material.dart';

class EColors{
  EColors._();

  // Primary colors
  static const Color primary = Color(0xFF4b68ff); // 0xFF i required to add before the color code in dart...which indentifies the hexadecimal color format
  static const Color secondary = Color(0xFFFFE24B); // 0xFF i required to add before the color code in dart...which indentifies the hexadecimal color format
  static const Color accent = Color(0xFFB0C7FF); // 0xFF i required to add before the color code in dart...which indentifies the hexadecimal color format
  static const Color transparent = Colors.transparent;

  // Gradient colors: smooth transition of two or more colors
  static const Gradient linerGradient = LinearGradient(
    begin: Alignment(0.0, 0.0),
    end: Alignment(0.707, -0.707),
    colors: [
      Color(0xFFFF9A9E),
      Color(0xFFFAD0C4),
      Color(0xFFFAD0C4),
    ]
  );

  // Text colors
  static const Color textPrimary = Color(0xFF333333); // 0xFF i required to add before the color code in dart...which indentifies the hexadecimal color format
  static const Color textSecondary = Color(0xFF6C7570); // 0xFF i required to add before the color code in dart...which indentifies the hexadecimal color format
  static const Color textWhite = Color(0xFFF6F6F6); // 0xFF i required to add before the color code in dart...which indentifies the hexadecimal color format

  // background colors
  static const Color light = Color(0xFFF6F6F6); // 0xFF i required to add before the color code in dart...which indentifies the hexadecimal color format
  static const Color dark = Color(0xFF272727); // 0xFF i required to add before the color code in dart...which indentifies the hexadecimal color format
  static const Color primaryBackground = Color(0xFFF3F5FF); // 0xFF i required to add before the color code in dart...which indentifies the hexadecimal color format

  // Background Container Colors
  static const Color lightContainer = Color(0xFFF6F6F6); // 0xFF i required to add before the color code in dart...which indentifies the hexadecimal color format
  static  Color darkContainer = EColors.white.withValues(alpha:0.1); // 0xFF i required to add before the color code in dart...which indentifies the hexadecimal color format

  // Button Colors
  static const Color buttonPrimary = Color(0xFF4B68FF); // 0xFF i required to add before the color code in dart...which indentifies the hexadecimal color format
  static const Color buttonSecondary = Color(0xFF6C7570); // 0xFF i required to add before the color code in dart...which indentifies the hexadecimal color format
  static const Color buttonDisabled = Color(0xFFC4C4C4); // 0xFF i required to add before the color code in dart...which indentifies the hexadecimal color format

  // Border Colors
  static const Color borderPrimary = Color(0xFFD9D9D9); // 0xFF i required to add before the color code in dart...which indentifies the hexadecimal color format
  static const Color borderSecondary = Color(0xFFE6E6E6); // 0xFF i required to add before the color code in dart...which indentifies the hexadecimal color format

  // Error and Validation Colors
  static const Color error = Color(0xFFD32F2F); // 0xFF i required to add before the color code in dart...which indentifies the hexadecimal color format
  static const Color success = Color(0xFF388E3C); // 0xFF i required to add before the color code in dart...which indentifies the hexadecimal color format
  static const Color warning = Color(0xFFF57C00); // 0xFF i required to add before the color code in dart...which indentifies the hexadecimal color format
  static const Color info = Color(0xFF1976D2); // 0xFF i required to add before the color code in dart...which indentifies the hexadecimal color format

  // Neutral Shades
  static const Color black = Color(0xFF232323); // 0xFF i required to add before the color code in dart...which indentifies the hexadecimal color format
  static const Color darkerGrey = Color(0xFF4F4F4F); // 0xFF i required to add before the color code in dart...which indentifies the hexadecimal color format
  static const Color darkGrey = Color(0xFF939393); // 0xFF i required to add before the color code in dart...which indentifies the hexadecimal color format
  static const Color grey = Color(0xFFE0E0E0); // 0xFF i required to add before the color code in dart...which indentifies the hexadecimal color format
  static const Color softGrey = Color(0xFFF4F4F4); // 0xFF i required to add before the color code in dart...which indentifies the hexadecimal color format
  static const Color lightGrey = Color(0xFFF9F9F9); // 0xFF i required to add before the color code in dart...which indentifies the hexadecimal color format
  static const Color white = Color(0xFFFFFFFF); // 0xFF i required to add before the color code in dart...which indentifies the hexadecimal color format
  static const Color green = Colors.green; // 0xFF i required to add before the color code in dart...which indentifies the hexadecimal color format
  static const Color amber = Colors.amber; // 0xFF i required to add before the color code in dart...which indentifies the hexadecimal color format

}
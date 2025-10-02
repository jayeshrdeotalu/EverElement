import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart';
import 'dart:io';
import 'package:flutter/foundation.dart';


// Contains all the basic function which are required by the deice.

class EDeviceUtils{
  EDeviceUtils._();

  // Hides the keyboard
  static void hideKeyboard(BuildContext context){
    FocusScope.of(context).requestFocus(FocusNode());
  }

  // Checks the color of the status bar
  static Future<void> setStatusBarColor(Color color) async {
    SystemChrome.setSystemUIOverlayStyle(
      SystemUiOverlayStyle(statusBarColor: color),
    );
  }

  // Check if the device is in the landscape mode
  static bool isLandscapeOrientation(BuildContext context) {
    return MediaQuery.of(context).orientation == Orientation.landscape;
  }

  // Checks if the device is in the portrait mode
  static bool isPortraitOrientation(BuildContext context) {
    return MediaQuery.of(context).orientation == Orientation.portrait;
  }

  /// Toggles the application's full-screen mode.
  ///
  /// If [enable] is true, enters immersive sticky mode (hiding system bars).
  /// If false, returns to edge-to-edge mode (system bars are visible).
  static void setFullScreen(bool enable) {
    SystemChrome.setEnabledSystemUIMode(enable ? SystemUiMode.immersiveSticky : SystemUiMode.edgeToEdge);
  }

  // returns the height of the screen
  static double getScreenHeight(BuildContext context) {
    return MediaQuery.of(context).size.height;
  }

  // gets screen weidth
  static double getScreenWidth(BuildContext context) {
    return MediaQuery.of(context).size.width;
  }

  // returns pixel ration
  static double getPixelRatio(BuildContext context) {
    return MediaQuery.of(context).devicePixelRatio;
  }

  // returns height of status bar
  static double getStatusBarHeight(BuildContext context) {
    return MediaQuery.of(context).padding.top;
  }

  // returns height of bottom navigation bar
  static double getBottomNavigationBarHeight() {
    return kBottomNavigationBarHeight; // Standard Flutter constant (usually 56.0)
  }

  // Returns height of app bar
  static double getAppBarHeight() {
    return kToolbarHeight; // Standard Flutter constant (usually 56.0)
  }

  // current height of the keyboard
  static double getKeyboardHeight(BuildContext context) {
    final viewInsets = MediaQuery.of(context).viewInsets;
    return viewInsets.bottom;
  }

  // is keyboard visible
  static bool isKeyboardVisible(BuildContext context) {
    final viewInsets = MediaQuery.of(context).viewInsets;
    return viewInsets.bottom > 0;
  }

  // Hide status bar
  static void hideStatusBar() {
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.manual, overlays: []);
  }

  // Show status bar
  static void showStatusBar() {
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.manual, overlays: SystemUiOverlay.values);
  }

  // checks internet connection
  static Future<bool> hasInternetConnection() async {
    try {
      final result = await InternetAddress.lookup('example.com');
      return result.isNotEmpty && result[0].rawAddress.isNotEmpty;
    } on SocketException catch (_) {
      return false;
    }
  }

  // Checks os

  static bool isIOS() {
    return Platform.isIOS;
  }

  /// Checks if the current operating system is Android.
  static bool isAndroid() {
    return Platform.isAndroid;
  }

  static bool isMobilePlatform() {
    // The check for kIsWeb is important for web-based Flutter applications.
    if (kIsWeb) {
      return false;
    }
    return Platform.isAndroid || Platform.isIOS;
  }

  // Provides vibration on feedback
  static void vibrate() {
    HapticFeedback.vibrate();
  }

  // Sets the preferred screen orientations for the application.
  static Future<void> setPreferredOrientations(List<DeviceOrientation> orientations) async {
    await SystemChrome.setPreferredOrientations(orientations);
  }

  // Throws an exception if the URL cannot be launched.
  static Future<void> launchUrl(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(url);
    } else {
      throw 'Could not launch $url';
    }
  }

}
import 'package:flutter/material.dart';
import 'package:mobile_app/utlis/theme/theme.dart';

// **NOTE:** All custom classes start from 'E'

void main() {
  runApp(const App());
}

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      themeMode: ThemeMode.system, // Keeps the theme same as system's theme.
      theme: EAppTheme.lightTheme, // When the theme mode is light, the styles and theme in this theme data will be reflected
      darkTheme: EAppTheme.darkTheme, // Same as above for the dark theme.

    );
  }
}


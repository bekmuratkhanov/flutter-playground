import 'package:flutter/material.dart';

import 'entering.dart';

void main() {
  runApp(GosPreparation());
}

class GosPreparation extends StatelessWidget {
  const GosPreparation({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Entering(),
      theme: ThemeData(
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.black,
            foregroundColor: Colors.white,
            textStyle: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}

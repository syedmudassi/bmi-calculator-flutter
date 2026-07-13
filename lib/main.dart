import 'package:flutter/material.dart';
import 'screens/input_page.dart';

void main() {
  runApp(const BmiCalculator());
}

class BmiCalculator extends StatelessWidget {
  const BmiCalculator({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        scaffoldBackgroundColor: Color(0xFF0A0E21),
        appBarTheme: AppBarTheme(backgroundColor: Color(0xFF0A0E21)),
        textTheme: TextTheme(bodyMedium: TextStyle(color: Colors.white)),
      ),
      home:

      Inputpage(
      ),

    );
  }
}




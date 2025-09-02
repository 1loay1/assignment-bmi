import 'package:flutter/material.dart';
import 'package:loay_bmi_assignment/core/colors.dart';
import 'package:loay_bmi_assignment/page/bmi_screen.dart';
void main() {
  runApp(const MainApp());
}
class MainApp extends StatelessWidget {
  const MainApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // i am sorry for submitting it again at 9/2 becuase i submitted a old file on github at 9/1
      debugShowCheckedModeBanner: false,
      theme: 
      ThemeData(scaffoldBackgroundColor: 
      AppColors.backgroundgColor),
      home: BmiScreen(),
    );
  }
}
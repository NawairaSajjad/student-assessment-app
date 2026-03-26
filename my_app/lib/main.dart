import 'package:flutter/material.dart';
import 'package:my_app/dashboard.dart';
import 'package:my_app/home.dart';

import 'package:my_app/splash.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home:Splash()
      // Dashboard()
      //  Home() ,
    );
  }
}
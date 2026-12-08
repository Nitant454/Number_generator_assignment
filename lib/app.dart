import 'package:flutter/material.dart';
import 'package:number_generator/pages/numbergenerator_page.dart';

class MyApp extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: NumbergeneratorPage(),
    );
  }
}
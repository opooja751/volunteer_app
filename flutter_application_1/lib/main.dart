// ignore_for_file: use_key_in_widget_constructors, unused_import

import 'package:flutter/material.dart';
import 'package:flutter_application_1/screens.dart/home_screen.dart';
import 'package:flutter_application_1/screens.dart/volunteer_form_screen.dart';


void main() => runApp(NGOApp());

class NGOApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
     
  debugShowCheckedModeBanner: false, // ✅ Add this line
  title: 'NGO Volunteer App',
  theme: ThemeData(primarySwatch: Colors.green),
  home: HomeScreen(),
  routes: {
    '/home': (context) => HomeScreen(),
    '/volunteer': (context) => VolunteerFormScreen(),
  },
);

  
  }
}

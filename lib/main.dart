import 'package:air_india/air_india_bottom_navigation/air_india_bottomnavigation.dart';
import 'package:air_india/air_india_bottom_navigation/home_screen.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(AirIndia());
}

class AirIndia extends StatelessWidget {
  const AirIndia({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        debugShowCheckedModeBanner: false,
        home: AirIndiaBottomNavigation());
  }
}

import 'package:flutter/cupertino.dart';

class FlightStatusScreen extends StatefulWidget {
  const FlightStatusScreen({super.key});

  @override
  State<FlightStatusScreen> createState() => _FlightStatusScreenState();
}

class _FlightStatusScreenState extends State<FlightStatusScreen> {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text("Flight Status"),
    );
  }
}

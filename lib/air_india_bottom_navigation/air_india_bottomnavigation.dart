import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:air_india/air_india_bottom_navigation/book_flight_screen.dart';
import 'package:air_india/air_india_bottom_navigation/my_trip_screen.dart';
import 'package:air_india/air_india_bottom_navigation/home_screen.dart';
import 'package:air_india/air_india_bottom_navigation/flight_status_screen.dart';
import 'package:air_india/air_india_bottom_navigation/loyalty_screen.dart';

class AirIndiaBottomNavigation extends StatefulWidget {
  const AirIndiaBottomNavigation({super.key});

  @override
  State<AirIndiaBottomNavigation> createState() =>
      _PhonePeBottomNavigationState();
}

class _PhonePeBottomNavigationState extends State<AirIndiaBottomNavigation> {
  int _selectedIndex = 0;

  List<Widget> screen = [
    HomeScreen(),
    BookFlightScreen(),
    MyTripScreen(),
    FlightStatusScreen(),
    LoyaltyScreen(),
  ];

  void _onTappedItem(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: screen[_selectedIndex],
      // floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar: BottomAppBar(
        color: Colors.white,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            buildBtnNavItem(context, Icons.home, "Home", 0),
            buildBtnNavItem(context, Icons.flight, "Book Flight", 1),
            buildBtnNavItem(context, Icons.luggage, "My Trip", 2),
            buildBtnNavItem(context, Icons.flight_takeoff, "Flight Status", 3),
            buildBtnNavItem(context, Icons.person, "Loyalty", 4),
          ],
        ),
      ),
    );
  }

  Widget buildBtnNavItem(
    BuildContext context,
    IconData icon,
    String label,
    int index,
  ) {
    final screenHeight = MediaQuery.of(context).size.height;

    bool isSelected = _selectedIndex == index;

    return GestureDetector(
      onTap: () => _onTappedItem(index),
      child: SizedBox(
        height: screenHeight / 20,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: isSelected ? Colors.black : Colors.grey),
            Text(
              label,
              style: TextStyle(
                color: isSelected ? Colors.black87 : Colors.grey,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

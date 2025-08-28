import 'package:flutter/cupertino.dart';

class BookFlightScreen extends StatefulWidget {
  const BookFlightScreen({super.key});

  @override
  State<BookFlightScreen> createState() => _BookFlightScreenState();
}

class _BookFlightScreenState extends State<BookFlightScreen> {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text("Book Flight"),
    );
  }
}

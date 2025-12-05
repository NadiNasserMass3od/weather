import 'package:flutter/material.dart';
import 'package:weather/colors/colors.dart';

class ErrorScreen extends StatelessWidget {
  const ErrorScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Expanded(
        child: Center(
      child: Column(
        children: [
          Text(
            "Something error!!!",
            style: TextStyle(
              color: white,
              fontSize: MediaQuery.of(context).size.width * 0.1,
            ),
          ),
          Text(
            "Try again",
            style: TextStyle(
              color: white,
              fontSize: MediaQuery.of(context).size.width * 0.1,
            ),
          ),
        ],
      ),
    ));
  }
}

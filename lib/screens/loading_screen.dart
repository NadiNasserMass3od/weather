import 'package:flutter/material.dart';
import 'package:weather/colors/colors.dart';

class LoadingScreen extends StatelessWidget {
  const LoadingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Center(
        child: CircularProgressIndicator(
          color: white,
          backgroundColor: white.withOpacity(0.2),
          strokeAlign: 5,
          strokeWidth: 8,
        ),
      ),
    );
  }
}

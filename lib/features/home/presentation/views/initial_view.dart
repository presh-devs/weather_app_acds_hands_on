import 'package:flutter/material.dart';

class InitialView extends StatelessWidget {
  const InitialView({super.key});
  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.search, size: 60, color: Colors.grey),
          SizedBox(height: 16),
          Text(
            'Search for a city to get weather details',
            style: TextStyle(fontSize: 18, color: Colors.grey),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

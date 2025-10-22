import 'package:acds_handson/features/home/data/models/hour.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class HourlyForecastCard extends StatelessWidget {
  final Hour hour;
  const HourlyForecastCard({super.key, required this.hour});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 8),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(DateFormat.j().format(DateTime.parse(hour.time ?? ''))),
            Image.network(hour.conditionIcon ?? '', width: 40, height: 40),
            Text('${hour.tempC!.round()}°C'),
          ],
        ),
      ),
    );
  }
}

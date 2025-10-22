import 'package:acds_handson/features/home/data/models/forecast_day.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class DailyForecastTile extends StatelessWidget {
  final ForecastDay day;
  const DailyForecastTile({super.key, required this.day});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: ListTile(
        leading: Image.network(day.day.conditionIcon, width: 50, height: 50),
        title: Text(
          DateFormat.EEEE().format(DateTime.parse(day.date)),
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(day.day.conditionText),
        trailing: Text(
          '${day.day.maxTempC.round()}° / ${day.day.minTempC.round()}°',
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}

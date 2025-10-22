import 'package:acds_handson/features/home/data/models/forecast.dart';
import 'package:acds_handson/features/home/presentation/widgets/daily_forecast_tile.dart';
import 'package:flutter/material.dart';

class ForecastTab extends StatelessWidget {
  final Forecast forecast;
  const ForecastTab({super.key, required this.forecast});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.symmetric(vertical: 16),
      itemCount: forecast.forecastday.length,
      itemBuilder: (context, index) {
        final day = forecast.forecastday[index];
        return DailyForecastTile(day: day);
      },
    );
  }
}

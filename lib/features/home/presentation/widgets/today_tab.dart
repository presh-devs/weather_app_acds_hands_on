import 'package:acds_handson/features/home/data/models/weather_model.dart';
import 'package:acds_handson/features/home/presentation/widgets/current_weather_card.dart';
import 'package:acds_handson/features/home/presentation/widgets/hourly_forecast_card.dart';
import 'package:flutter/material.dart';

class TodayTab extends StatelessWidget {
  final Weather weather;
  const TodayTab({super.key, required this.weather});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CurrentWeatherCard(current: weather.current),
            const SizedBox(height: 24),
            Text(
              "Hourly Forecast",
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 8),
            SizedBox(
              height: 120,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: weather.forecast.forecastday[0].hour.length,
                itemBuilder: (context, index) {
                  final hour = weather.forecast.forecastday[0].hour[index];
                  return HourlyForecastCard(hour: hour);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

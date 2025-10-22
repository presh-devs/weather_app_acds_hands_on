import 'package:acds_handson/features/home/data/models/marine_weather.dart';
import 'package:acds_handson/features/home/data/models/weather_model.dart';
import 'package:acds_handson/features/home/presentation/widgets/forecast_tab.dart';
import 'package:acds_handson/features/home/presentation/widgets/marine_tab.dart';
import 'package:acds_handson/features/home/presentation/widgets/today_tab.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class WeatherDisplay extends StatelessWidget {
  final Weather weather;
  final MarineWeather marineWeather;

  const WeatherDisplay({super.key, required this.weather, required this.marineWeather});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '${weather.location.name}, ${weather.location.country}',
            style: Theme.of(
              context,
            ).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.bold),
          ),
          Text(
            DateFormat.yMMMMEEEEd().format(
              DateTime.parse(weather.location.localtime),
            ),
            style: Theme.of(
              context,
            ).textTheme.titleMedium?.copyWith(color: Colors.grey[700]),
          ),
          const SizedBox(height: 20),
          const TabBar(
            tabs: [
              Tab(text: 'Today'),
              Tab(text: 'Forecast'),
              Tab(text: 'Marine'),
            ],
          ),
          Expanded(
            child: TabBarView(
              children: [
                TodayTab(weather: weather),
                ForecastTab(forecast: weather.forecast),

                MarineTab(marineWeather: marineWeather),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

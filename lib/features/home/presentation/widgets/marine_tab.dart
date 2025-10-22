import 'package:acds_handson/features/home/data/models/marine_weather.dart';
import 'package:acds_handson/features/home/presentation/widgets/marine_info_card.dart';
import 'package:acds_handson/features/home/presentation/widgets/tide_info_card.dart';
import 'package:flutter/material.dart';

class MarineTab extends StatelessWidget {
  final MarineWeather marineWeather;
  const MarineTab({super.key, required this.marineWeather});

  @override
  Widget build(BuildContext context) {
   
    if (marineWeather.forecastday.isEmpty ||
        marineWeather.forecastday[0].hour.isEmpty) {
      return const Center(
        child: Padding(
          padding: EdgeInsets.all(16.0),
          child: Text(
            'Marine and Tide data not available for this location.',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 16, color: Colors.grey),
          ),
        ),
      );
    }

    final todayMarineHour = marineWeather.forecastday[0].hour.firstWhere(
      (h) => DateTime.parse(h.time).hour >= DateTime.now().hour,
      orElse: () => marineWeather.forecastday[0].hour.last,
    );

    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: Column(
        children: [
          MarineInfoCard(hour: todayMarineHour),
          const SizedBox(height: 24),
          TideInfoCard(tides: marineWeather.forecastday[0].day.tides[0]),
        ],
      ),
    );
  }
}

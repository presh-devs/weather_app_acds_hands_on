import 'package:acds_handson/features/home/data/models/current_weather.dart';
import 'package:flutter/material.dart';

class CurrentWeatherCard extends StatelessWidget {
  final CurrentWeather current;
  const CurrentWeatherCard({super.key, required this.current});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      '${current.tempC.round()}°C',
                      style: const TextStyle(
                        fontSize: 56,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Image.network(
                      current.conditionIcon,
                      width: 60,
                      height: 60,
                      fit: BoxFit.cover,
                    ),
                  ],
                ),
                Text(
                  current.conditionText,
                  style: const TextStyle(fontSize: 18, color: Colors.grey),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 10),
                Text('Humidity: ${current.humidity}%'),
                Text('Wind: ${current.windKph.round()} kph'),
              ],
            ),
          ],
        ),
      ),
    );
  }
}


import 'package:acds_handson/features/home/data/models/current_weather.dart';
import 'package:acds_handson/features/home/data/models/forecast.dart';
import 'package:acds_handson/features/home/data/models/location.dart';

class Weather {
  final Location location;
  final CurrentWeather current;
  final Forecast forecast;

  Weather({
    required this.location,
    required this.current,
    required this.forecast,
  });

  factory Weather.fromJson(Map<String, dynamic> json) {
    return Weather(
      location: Location.fromJson(json['location']),
      current: CurrentWeather.fromJson(json['current']),
      forecast: Forecast.fromJson(json['forecast']),
    );
  }
}

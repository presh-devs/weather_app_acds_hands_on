import 'package:acds_handson/features/home/data/models/marine_forecast_day.dart';

class MarineWeather {
  final List<MarineForecastDay> forecastday;

  MarineWeather({required this.forecastday});

  factory MarineWeather.fromJson(Map<String, dynamic> json) {
    var forecastdayList = <MarineForecastDay>[];

    if (json['forecast'] != null && json['forecast']['forecastday'] != null) {
      final forecastData = json['forecast']['forecastday'] as List;
      forecastdayList =
          forecastData.map((i) => MarineForecastDay.fromJson(i)).toList();
    }

    return MarineWeather(
      forecastday: forecastdayList,
    );
  }
}
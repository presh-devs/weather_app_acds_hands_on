import 'package:acds_handson/features/home/data/models/forecast_day.dart';
class Forecast {
  final List<ForecastDay> forecastday;

  Forecast({required this.forecastday});

  factory Forecast.fromJson(Map<String, dynamic> json) {
    var list = json['forecastday'] as List;
    List<ForecastDay> forecastdayList =
        list.map((i) => ForecastDay.fromJson(i)).toList();
    return Forecast(forecastday: forecastdayList);
  }
}
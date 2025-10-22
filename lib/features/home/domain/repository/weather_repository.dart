
import 'package:acds_handson/features/home/data/models/marine_weather.dart';
import 'package:acds_handson/features/home/data/models/weather_model.dart';

abstract class WeatherRepository {
  Future<Weather> getRealtimeWeather(String city);
  Future<Weather> getForecastWeather(String city, int days);
  Future<MarineWeather> getMarineWeather(String city, int days);
  Future<Weather> getFutureWeather(String city);
}
import 'dart:developer';

import 'package:acds_handson/features/home/data/datasource/weather_datasource.dart';
import 'package:acds_handson/features/home/data/models/marine_weather.dart';
import 'package:acds_handson/features/home/data/models/weather_model.dart';
import 'package:acds_handson/features/home/domain/repository/weather_repository.dart';

class WeatherRepositoryImpl implements WeatherRepository {
  final WeatherRemoteDataSource remoteDataSource;

  WeatherRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Weather> getRealtimeWeather(String city) async {
    try {
      final result = await remoteDataSource.getForecastWeather(city, 1);
      //  log(result.toString());
      return Weather.fromJson(result);
    } catch (e) {
      throw Exception('Error fetching real-time weather: $e');
    }
  }

  @override
  Future<Weather> getForecastWeather(String city, int days) async {
    try {
      final result = await remoteDataSource.getForecastWeather(city, days);

      return Weather.fromJson(result);
    } catch (e, trace) {
      throw Exception('Error fetching forecast weather: $e');
    }
  }

  @override
  Future<Weather> getFutureWeather(String city) async {
    try {
      final result = await remoteDataSource.getFutureWeather(city);
      log(result.toString());
      return Weather.fromJson(result);
    } catch (e) {
      throw Exception('Error fetching future weather: $e');
    }
  }

  @override
  Future<MarineWeather> getMarineWeather(String city, int days) async {
    try {
      final result = await remoteDataSource.getMarineWeather(city, days);

      return MarineWeather.fromJson(result);
    } catch (e) {
      throw Exception('Error fetching marine weather: $e');
    }
  }
}

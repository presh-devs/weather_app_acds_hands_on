import 'dart:developer';

import 'package:acds_handson/core/api_constants.dart';
import 'package:dio/dio.dart';

abstract class WeatherRemoteDataSource {
  Future<Map<String, dynamic>> getRealtimeWeather(String city);
  Future<Map<String, dynamic>> getForecastWeather(String city, int days);
  Future<Map<String, dynamic>> getFutureWeather(String city);
  Future<Map<String, dynamic>> getMarineWeather(String city, int days);
}

class WeatherRemoteDataSourceImpl implements WeatherRemoteDataSource {
  final Dio dio;

  WeatherRemoteDataSourceImpl({required this.dio});

  @override
  Future<Map<String, dynamic>> getRealtimeWeather(String city) async {
    try {
      final response = await dio.get(
        ApiConstants.baseUrl + ApiConstants.realtimeEndpoint,
        queryParameters: {'key': ApiConstants.apiKey, 'q': city},
      );
      // log(  response.data.toString());
      return response.data;
    } on DioException catch (e) {
      throw Exception('Failed to load real-time weather: ${e.message}');
    }
  }

  @override
  Future<Map<String, dynamic>> getForecastWeather(String city, int days) async {
    try {
      final response = await dio.get(
        ApiConstants.baseUrl + ApiConstants.forecastEndpoint,
        queryParameters: {'key': ApiConstants.apiKey, 'q': city, 'days': days},
      );
      //  log(  response.data.toString());
      return response.data;
    } on DioException catch (e) {
      throw Exception('Failed to load forecast weather: ${e.message}');
    }
  }

  @override
  Future<Map<String, dynamic>> getMarineWeather(String city, int days) async {
    try {
      final response = await dio.get(
        ApiConstants.baseUrl + ApiConstants.marineEndpoint,
        queryParameters: {'key': ApiConstants.apiKey, 'q': city, 'days': days},
      );

      return response.data;
    } on DioException catch (e) {
      throw Exception('Failed to load marine weather: ${e.message}');
    }
  }

  @override
  Future<Map<String, dynamic>> getFutureWeather(String city) async {
    try {
      final response = await dio.get(
        ApiConstants.baseUrl + ApiConstants.futureEndpoint,
        queryParameters: {'key': ApiConstants.apiKey, 'q': city},
      );
      
      log(response.data.toString());
      return response.data;
    } on DioException catch (e, trace) {
      // log(  trace.toString());
      throw Exception('Failed to load future weather: ${e.message}');
    }
  }
}

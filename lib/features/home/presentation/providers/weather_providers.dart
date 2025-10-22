import 'package:acds_handson/core/providers/dio_provider.dart';
import 'package:acds_handson/features/home/data/datasource/weather_datasource.dart';
import 'package:acds_handson/features/home/data/models/marine_weather.dart';
import 'package:acds_handson/features/home/data/models/weather_model.dart';
import 'package:acds_handson/features/home/data/repository/weather_repository_impl.dart';
import 'package:acds_handson/features/home/domain/repository/weather_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';

final weatherRemoteDataSourceProvider = Provider<WeatherRemoteDataSource>((
  ref,
) {
  final dio = ref.watch(dioProvider);
  return WeatherRemoteDataSourceImpl(dio: dio);
});

final weatherRepositoryProvider = Provider<WeatherRepository>((ref) {
  final remoteDataSource = ref.watch(weatherRemoteDataSourceProvider);
  return WeatherRepositoryImpl(remoteDataSource: remoteDataSource);
});

abstract class WeatherState {
  const WeatherState();
}

class WeatherInitial extends WeatherState {
  const WeatherInitial();
}

class WeatherLoading extends WeatherState {
  const WeatherLoading();
}

class WeatherLoaded extends WeatherState {
  final Weather? weather;
  final MarineWeather? marineWeather;
  final Weather? futureWeather;
  const WeatherLoaded({this.weather, this.marineWeather, this.futureWeather});
}

class WeatherError extends WeatherState {
  final String message;
  const WeatherError(this.message);
}

class WeatherNotifier extends StateNotifier<WeatherState> {
  final WeatherRepository _weatherRepository;

  WeatherNotifier(this._weatherRepository) : super(const WeatherInitial());

  Future<void> fetchWeather(String city) async {
    try {
      state = const WeatherLoading();
      final weather = await _weatherRepository.getForecastWeather(city, 14);
      final marineWeather = await _weatherRepository.getMarineWeather(city, 1);
      // final futureWeather = await _weatherRepository.getFutureWeather(city);
      state = WeatherLoaded(weather: weather, marineWeather: marineWeather, );
    } catch (e) {
      state = WeatherError(e.toString().replaceAll("Exception: ", ""));
    }
  }
}

final weatherNotifierProvider =
    StateNotifierProvider<WeatherNotifier, WeatherState>((ref) {
      final repository = ref.watch(weatherRepositoryProvider);
      return WeatherNotifier(repository);
    });

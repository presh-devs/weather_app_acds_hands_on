import 'package:acds_handson/core/widgets/error_widgets.dart';
import 'package:acds_handson/core/widgets/loading_widgets.dart';
import 'package:acds_handson/features/home/presentation/providers/weather_providers.dart';
import 'package:acds_handson/features/home/presentation/views/initial_view.dart';
import 'package:acds_handson/features/home/presentation/views/weather_display.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  final TextEditingController _cityController = TextEditingController();
  String _city = 'Lagos';

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(weatherNotifierProvider.notifier).fetchWeather(_city);
    });
  }

  @override
  void dispose() {
    _cityController.dispose();
    super.dispose();
  }

  void _search() {
    if (_cityController.text.isNotEmpty) {
      setState(() {
        _city = _cityController.text;
      });
      ref
          .read(weatherNotifierProvider.notifier)
          .fetchWeather(_cityController.text);
      _cityController.clear();
      FocusScope.of(context).unfocus();
    }
  }

  @override
  Widget build(BuildContext context) {
    final weatherState = ref.watch(weatherNotifierProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('ACDS Weather App'), elevation: 0),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _cityController,
              decoration: InputDecoration(
                labelText: 'Enter City Name',
                suffixIcon: IconButton(
                  icon: const Icon(Icons.search),
                  onPressed: _search,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onSubmitted: (_) => _search(),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: switch (weatherState) {
                WeatherInitial() => const InitialView(),
                WeatherLoading() => const LoadingWidget(),
                WeatherError(message: final msg) => ErrorDisplayWidget(
                  message: msg,
                  onRetry: () => ref
                      .read(weatherNotifierProvider.notifier)
                      .fetchWeather(_city),
                ),
                WeatherLoaded(
                  weather: final weather,
                  marineWeather: final marine,
                ) =>
                  WeatherDisplay(weather: weather!, marineWeather: marine!),

                WeatherState() => throw UnimplementedError(),
              },
            ),
          ],
        ),
      ),
    );
  }
}

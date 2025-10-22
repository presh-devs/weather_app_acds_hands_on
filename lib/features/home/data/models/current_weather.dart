class CurrentWeather {
  final double tempC;
  final double tempF;
  final String conditionText;
  final String conditionIcon;
  final double windKph;
  final int humidity;
  final int cloud;
  final double feelslikeC;
  final double pressureMb;
  final double visKm;
  final double uv;

  CurrentWeather({
    required this.tempC,
    required this.tempF,
    required this.conditionText,
    required this.conditionIcon,
    required this.windKph,
    required this.humidity,
    required this.cloud,
    required this.feelslikeC,
    required this.pressureMb,
    required this.visKm,
    required this.uv,
  });

  factory CurrentWeather.fromJson(Map<String, dynamic> json) {
    return CurrentWeather(
      tempC: (json['temp_c'] as num).toDouble(),
      tempF: (json['temp_f'] as num).toDouble(),
      conditionText: json['condition']['text'] as String,
      conditionIcon: 'https:${json['condition']['icon']}',
      windKph: (json['wind_kph'] as num).toDouble(),
      humidity: json['humidity'] as int,
      cloud: json['cloud'] as int,
      feelslikeC: (json['feelslike_c'] as num).toDouble(),
      pressureMb: (json['pressure_mb'] as num).toDouble(),
      visKm: (json['vis_km'] as num).toDouble(),
      uv: (json['uv'] as num).toDouble(),
    );
  }
}
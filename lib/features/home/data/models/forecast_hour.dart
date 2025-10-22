class ForecastHour {
  final String time;
  final double tempC;
  final String conditionText;
  final String conditionIcon;
  final double windKph;
  final int humidity;
  final int cloud;
  final double feelslikeC;
  final double precipMm;
  final int chanceOfRain;

  ForecastHour({
    required this.time,
    required this.tempC,
    required this.conditionText,
    required this.conditionIcon,
    required this.windKph,
    required this.humidity,
    required this.cloud,
    required this.feelslikeC,
    required this.precipMm,
    required this.chanceOfRain,
  });

  factory ForecastHour.fromJson(Map<String, dynamic> json) {
    return ForecastHour(
      time: json['time'] as String,
      tempC: (json['temp_c'] as num).toDouble(),
      conditionText: json['condition']['text'] as String,
      conditionIcon: 'https:${json['condition']['icon']}',
      windKph: (json['wind_kph'] as num).toDouble(),
      humidity: json['humidity'] as int,
      cloud: json['cloud'] as int,
      feelslikeC: (json['feelslike_c'] as num).toDouble(),
      precipMm: (json['precip_mm'] as num).toDouble(),
      chanceOfRain: json['chance_of_rain'] as int,
    );
  }
}
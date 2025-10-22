import 'package:acds_handson/features/home/data/models/day.dart';
import 'package:acds_handson/features/home/data/models/hour.dart';

class ForecastDay {
  final String date;
  final Day day;
  final List<Hour> hour;

  ForecastDay({
    required this.date,
    required this.day,
    required this.hour,
  });

  factory ForecastDay.fromJson(Map<String, dynamic> json) {
    var hourList = json['hour'] as List;
    List<Hour> hours = hourList.map((i) => Hour.fromJson(i)).toList();
    return ForecastDay(
      date: json['date'],
      day: Day.fromJson(json['day']),
      hour: hours,
    );
  }
}

class ForecastDayDetail {
  final double maxTempC;
  final double minTempC;
  final double avgTempC;
  final double maxWindKph;
  final double totalPrecipMm;
  final double avgVisKm;
  final int avgHumidity;
  final int dailyChanceOfRain;
  final String conditionText;
  final String conditionIcon;
  final double uv;

  ForecastDayDetail({
    required this.maxTempC,
    required this.minTempC,
    required this.avgTempC,
    required this.maxWindKph,
    required this.totalPrecipMm,
    required this.avgVisKm,
    required this.avgHumidity,
    required this.dailyChanceOfRain,
    required this.conditionText,
    required this.conditionIcon,
    required this.uv,
  });

  factory ForecastDayDetail.fromJson(Map<String, dynamic> json) {
    return ForecastDayDetail(
      maxTempC: (json['maxtemp_c'] as num).toDouble(),
      minTempC: (json['mintemp_c'] as num).toDouble(),
      avgTempC: (json['avgtemp_c'] as num).toDouble(),
      maxWindKph: (json['maxwind_kph'] as num).toDouble(),
      totalPrecipMm: (json['totalprecip_mm'] as num).toDouble(),
      avgVisKm: (json['avgvis_km'] as num).toDouble(),
      avgHumidity: json['avghumidity'] as int,
      dailyChanceOfRain: json['daily_chance_of_rain'] as int,
      conditionText: json['condition']['text'] as String,
      conditionIcon: 'https:${json['condition']['icon']}',
      uv: (json['uv'] as num).toDouble(),
    );
  }
}
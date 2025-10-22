import 'package:acds_handson/features/home/data/models/day.dart';
import 'package:acds_handson/features/home/data/models/marine_hour.dart';




class MarineForecastDay {
  final String date;
  final Day day;
  final List<MarineHour> hour;

  MarineForecastDay({
    required this.date,
    required this.day,
    required this.hour,
  });

  factory MarineForecastDay.fromJson(Map<String, dynamic> json) {
    var hourList = json['hour'] as List;
    List<MarineHour> hours =
        hourList.map((i) => MarineHour.fromJson(i)).toList();

    return MarineForecastDay(
      date: json['date'],
      day: Day.fromJson(json['day']),
      hour: hours,
    );
  }
}
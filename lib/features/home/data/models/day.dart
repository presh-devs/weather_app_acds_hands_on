import 'package:acds_handson/features/home/data/models/tide_data.dart';

class Day {
  final double maxTempC;
  final double minTempC;
  final double avgTempC;
  final double maxWindKph;
  final double totalPrecipMm;
  final double avgVisKm;
  final int avgHumidity;
  final String conditionText;
  final String conditionIcon;
  final double uv;
  final List<List<TideData>> tides;

  Day({
    required this.maxTempC,
    required this.minTempC,
    required this.avgTempC,
    required this.maxWindKph,
    required this.totalPrecipMm,
    required this.avgVisKm,
    required this.avgHumidity,
    required this.conditionText,
    required this.conditionIcon,
    required this.uv,
    required this.tides,
  });

  factory Day.fromJson(Map<String, dynamic> json) {
    List<List<TideData>> tidesList = [];
    if (json['tides'] != null) {
      var tidesArray = json['tides'] as List;
      tidesList = tidesArray.map((tideGroup) {
        var tideList = tideGroup['tide'] as List;
        return tideList.map((i) => TideData.fromJson(i)).toList();
      }).toList();
    }

    return Day(
      maxTempC: (json['maxtemp_c'] as num).toDouble(),
      minTempC: (json['mintemp_c'] as num).toDouble(),
      avgTempC: (json['avgtemp_c'] as num).toDouble(),
      maxWindKph: (json['maxwind_kph'] as num).toDouble(),
      totalPrecipMm: (json['totalprecip_mm'] as num).toDouble(),
      avgVisKm: (json['avgvis_km'] as num).toDouble(),
      avgHumidity: json['avghumidity'] as int,
      conditionText: json['condition']['text'] as String,
      conditionIcon: 'https:${json['condition']['icon']}',
      uv: (json['uv'] as num).toDouble(),
      tides: tidesList,
    );
  }
}
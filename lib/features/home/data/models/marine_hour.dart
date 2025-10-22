class MarineHour {
  final String time;
  final double tempC;
  final String conditionText;
  final String conditionIcon;
  final double windKph;
  final int pressureMb;
  final int humidity;
  final int cloud;
  final double feelslikeC;
  final double windchillC;
  final double heatindexC;
  final double dewpointC;
  final double visKm;
  final double gustKph;
  final double sigHtMt;
  final double swellHtMt;
  final String swellDir;
  final double swellPeriodSecs;
  final double waterTempC;

  MarineHour({
    required this.time,
    required this.tempC,
    required this.conditionText,
    required this.conditionIcon,
    required this.windKph,
    required this.pressureMb,
    required this.humidity,
    required this.cloud,
    required this.feelslikeC,
    required this.windchillC,
    required this.heatindexC,
    required this.dewpointC,
    required this.visKm,
    required this.gustKph,
    required this.sigHtMt,
    required this.swellHtMt,
    required this.swellDir,
    required this.swellPeriodSecs,
    required this.waterTempC,
  });

  factory MarineHour.fromJson(Map<String, dynamic> json) {
    return MarineHour(
      time: json['time'],
      tempC: (json['temp_c'] as num).toDouble(),
      conditionText: json['condition']['text'],
      conditionIcon: 'https:${json['condition']['icon']}',
      windKph: (json['wind_kph'] as num).toDouble(),
      pressureMb: json['pressure_mb'],
      humidity: json['humidity'],
      cloud: json['cloud'],
      feelslikeC: (json['feelslike_c'] as num).toDouble(),
      windchillC: (json['windchill_c'] as num).toDouble(),
      heatindexC: (json['heatindex_c'] as num).toDouble(),
      dewpointC: (json['dewpoint_c'] as num).toDouble(),
      visKm: (json['vis_km'] as num).toDouble(),
      gustKph: (json['gust_kph'] as num).toDouble(),
      sigHtMt: (json['sig_ht_mt'] as num).toDouble(),
      swellHtMt: (json['swell_ht_mt'] as num).toDouble(),
      swellDir: json['swell_dir_16_point'],
      swellPeriodSecs: (json['swell_period_secs'] as num).toDouble(),
      waterTempC: (json['water_temp_c'] as num).toDouble(),
    );
  }
}

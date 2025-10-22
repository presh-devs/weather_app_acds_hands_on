class TideData {
  final String tideTime;
  final String tideHeightMt;
  final String tideType; 

  TideData({
    required this.tideTime,
    required this.tideHeightMt,
    required this.tideType,
  });

  factory TideData.fromJson(Map<String, dynamic> json) {
    return TideData(
      tideTime: json['tide_time'],
      tideHeightMt: (json['tide_height_mt'] ),
      tideType: json['tide_type'],
    );
  }
}

import 'package:acds_handson/features/home/data/models/marine_hour.dart';
import 'package:acds_handson/features/home/presentation/widgets/info_row.dart';
import 'package:flutter/material.dart';

class MarineInfoCard extends StatelessWidget {
  final MarineHour hour;
  const MarineInfoCard({super.key, required this.hour});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Marine Details",
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 16),
            InfoRow(label: 'Wave Height', value: '${hour.sigHtMt} m'),
            InfoRow(label: 'Swell Height', value: '${hour.swellHtMt} m'),
            InfoRow(label: 'Swell Direction', value: hour.swellDir),
            InfoRow(
              label: 'Swell Period',
              value: '${hour.swellPeriodSecs.round()} s',
            ),
            InfoRow(label: 'Water Temp', value: '${hour.tempC.round()}°C'),
          ],
        ),
      ),
    );
  }
}

import 'package:acds_handson/features/home/data/models/tide_data.dart';
import 'package:acds_handson/features/home/presentation/widgets/info_row.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class TideInfoCard extends StatelessWidget {
  final List<TideData> tides;

  const TideInfoCard({super.key, required this.tides});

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
              "Today's Tides",
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 16),
            ...tides.map(
              (tide) => InfoRow(
                label: tide.tideType,
                value: DateFormat.jm().format(DateTime.parse(tide.tideTime)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

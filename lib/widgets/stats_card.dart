import 'package:flutter/material.dart';
import '../models/dashboard_data.dart';

class StatsCard extends StatelessWidget {
  final StatsData data;

  const StatsCard({Key? key, required this.data}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: data.backgroundColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child:  Column(
        crossAxisAlignment: .start,
        children: [
          Text(
            data.title,
            style: const TextStyle(fontSize: 11,fontWeight: FontWeight.w500),
          ),
          const SizedBox(height: 8),
          Text(
            data.value,
            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 4),
            Text(
              data.percentage,
              style: const TextStyle(fontSize: 11, color: Colors.grey),
            ),
        ],
      ),
    );
  }
}

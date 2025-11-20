import 'package:flutter/material.dart';

class SalesChart extends StatelessWidget {
  const SalesChart({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: .start,
        children: [
          Row(
            mainAxisAlignment: .spaceBetween,
            children: const [
              Text(
                'Average sales Analysis',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              Text(
                'This week',
                style: TextStyle(fontSize: 12, color: Colors.grey),
              ),
            ],
          ),
          const SizedBox(height: 20),
          SizedBox(
            height: 150,
            child: Row(
              crossAxisAlignment: .end,
              mainAxisAlignment: .spaceAround,
              children: [
                _buildBar(0.8, Colors.blue),
                _buildBar(0.4, Colors.green),
                _buildBar(0.9, Colors.blue),
                _buildBar(0.5, Colors.green),
                _buildBar(0.7, Colors.blue),
                _buildBar(0.9, Colors.green),
                _buildBar(0.8, Colors.blue),
                _buildBar(0.75, Colors.green),
                _buildBar(0.7, Colors.green),
                _buildBar(0.5, Colors.green),
                _buildBar(0.9, Colors.green),
                _buildBar(0.4, Colors.green),
                _buildBar(0.8, Colors.blue),
                _buildBar(0.7, Colors.green),
                _buildBar(0.75, Colors.green),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _buildLegend(Colors.blue, 'Average Sales'),
              const SizedBox(width: 16),
              _buildLegend(Colors.green, 'Average Profits'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildBar(double height, Color color) {
    return Container(
      width: 12,
      height: 150 * height,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(4),
      ),
    );
  }

  Widget _buildLegend(Color color, String label) {
    return Row(
      children: [
        Container(
          width: 10,
          height: 10,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 6),
        Text(label, style: const TextStyle(fontSize: 11)),
      ],
    );
  }
}

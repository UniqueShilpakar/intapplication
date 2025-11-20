import 'package:flutter/material.dart';
import 'dart:math' as math;

class OrderDetailsCard extends StatelessWidget {
  const OrderDetailsCard({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext build) {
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
            children: const[
              Text(
                'Order Details',
                style: TextStyle(fontSize: 16,fontWeight: FontWeight.bold),
              ),
              Text(
                'Last 7 days',
                style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              SizedBox(
                width: 120,
                height: 120,
                child: CustomPaint(
                  painter: DonutChartPainter(),
                  child: const Center(
                    child: Column(
                      mainAxisAlignment: .center,
                      children: [
                        Text(
                          '89%',
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          'Totally Delivered',
                          style: TextStyle(fontSize: 10, color: Colors.grey),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 24),
              Expanded(
                child: Column(
                  crossAxisAlignment: .start,
                  children: [
                    const Text(
                      'profit 36%',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    const Text(
                      'More than last weeks',
                      style: TextStyle(fontSize: 11,color: Colors.grey),
                    ),
                    const SizedBox(height: 12),
                      _buildStatusItem(Colors.blue, 'To be submitted'),
                      _buildStatusItem(Colors.green, 'Completed'),
                      _buildStatusItem(Colors.grey, 'Abnormal'),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
//build statusitem
  Widget _buildStatusItem(Color color, String label) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6.0),
      child: Row(
        children: [
          Container(
            width: 10,
            height: 10,
            decoration: BoxDecoration(
              color: color,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 8),
          Text(
            label,
            style: const TextStyle(fontSize: 13, color: Colors.black87),
          ),
        ],
      ),
    );
  }
}

class DonutChartPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2;
    final strokeWidth = 15.0;

    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    // Green segment (89%)
    paint.color = Colors.green;
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      -math.pi / 2,
      2 * math.pi * 0.89,
      false,
      paint,
    );

    // Blue segment
    paint.color = Colors.blue;
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      -math.pi / 2 + 2 * math.pi * 0.89,
      2 * math.pi * 0.08,
      false,
      paint,
    );

    // Gray segment
    paint.color = Colors.grey[300]!;
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      -math.pi / 2 + 2 * math.pi * 0.97,
      2 * math.pi * 0.03,
      false,
      paint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
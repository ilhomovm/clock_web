import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';

class DurationPage extends StatefulWidget {
  const DurationPage({super.key});

  @override
  State<DurationPage> createState() => _DurationPageState();
}

class _DurationPageState extends State<DurationPage> {
  DateTime now = DateTime.now();
  Timer? timer;

  @override
  void initState() {
    super.initState();

    timer = Timer.periodic(const Duration(seconds: 1), (_) {
      setState(() {
        now = DateTime.now();
      });
    });
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff5f0e6),
      body: Center(
        child: Container(
          width: 340,
          height: 500,
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: const Color(0xffe8dcc7),
            borderRadius: BorderRadius.circular(25),
            border: Border.all(color: Colors.brown.shade700, width: 4),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.25),
                blurRadius: 20,
                offset: const Offset(5, 8),
              ),
            ],
          ),
          child: Column(
            children: [
              const SizedBox(height: 10),

              const Text(
                "CLASSIC CLOCK",
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.brown,
                  letterSpacing: 2,
                ),
              ),

              const SizedBox(height: 20),

              Expanded(
                child: CustomPaint(
                  painter: ClockPainter(now),
                  child: Container(),
                ),
              ),

              const SizedBox(height: 15),

              Text(
                "${now.day}/${now.month}/${now.year}",
                style: const TextStyle(
                  fontSize: 22,
                  color: Colors.brown,
                  fontWeight: FontWeight.w600,
                ),
              ),

              const SizedBox(height: 15),
            ],
          ),
        ),
      ),
    );
  }
}

class ClockPainter extends CustomPainter {
  final DateTime now;

  ClockPainter(this.now);

  @override
  void paint(Canvas canvas, Size size) {
    double radius = min(size.width / 2, size.height / 2) - 10;
    Offset center = Offset(size.width / 2, size.height / 2);

    Paint outer = Paint()
      ..color = Colors.brown.shade700
      ..style = PaintingStyle.stroke
      ..strokeWidth = 8;

    Paint inner = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.fill;

    canvas.drawCircle(center, radius, inner);
    canvas.drawCircle(center, radius, outer);

    // Numbers & marks
    for (int i = 1; i <= 12; i++) {
      double angle = (i * 30 - 90) * pi / 180;

      double x = center.dx + cos(angle) * (radius - 28);
      double y = center.dy + sin(angle) * (radius - 28);

      final textPainter = TextPainter(
        text: TextSpan(
          text: "$i",
          style: const TextStyle(
            fontSize: 22,
            color: Colors.brown,
            fontWeight: FontWeight.bold,
          ),
        ),
        textDirection: TextDirection.ltr,
      );

      textPainter.layout();
      textPainter.paint(
        canvas,
        Offset(x - textPainter.width / 2, y - textPainter.height / 2),
      );
    }

    double secAngle = (now.second * 6 - 90) * pi / 180;
    double minAngle = ((now.minute * 6) + now.second * 0.1 - 90) * pi / 180;
    double hourAngle =
        ((now.hour % 12) * 30 + now.minute * 0.5 - 90) * pi / 180;

    drawHand(canvas, center, hourAngle, radius * 0.5, 7, Colors.brown);
    drawHand(canvas, center, minAngle, radius * 0.7, 5, Colors.black87);
    drawHand(canvas, center, secAngle, radius * 0.8, 2, Colors.red);

    canvas.drawCircle(center, 8, Paint()..color = Colors.black);
  }

  void drawHand(Canvas canvas, Offset center, double angle, double length,
      double width, Color color) {
    Paint hand = Paint()
      ..color = color
      ..strokeWidth = width
      ..strokeCap = StrokeCap.round;

    Offset end = Offset(
      center.dx + cos(angle) * length,
      center.dy + sin(angle) * length,
    );

    canvas.drawLine(center, end, hand);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
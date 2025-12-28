import 'package:flutter/material.dart';

class TechBackground extends StatelessWidget {
  const TechBackground({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // Base dark background
        Container(
          color: const Color(0xFF000000),
        ),

        // Abstract blue shapes overlay (Visuvate style)
        Positioned.fill(
          child: CustomPaint(
            painter: AbstractBackgroundPainter(),
          ),
        ),

        // Subtle grid overlay
        const Positioned.fill(child: TechGridPainter()),

        // Radial gradient overlay for depth
        Container(
          decoration: BoxDecoration(
            gradient: RadialGradient(
              center: Alignment.center,
              radius: 0.8,
              colors: [
                Colors.transparent,
                const Color(0xFF000000).withOpacity(0.6),
                const Color(0xFF000000),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class AbstractBackgroundPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFF00D9FF).withOpacity(0.2)
      ..style = PaintingStyle.fill;

    // Large abstract blue shapes (Visuvate style)
    final path1 = Path()
      ..moveTo(size.width * 0.7, size.height * 0.1)
      ..quadraticBezierTo(
        size.width * 0.9,
        size.height * 0.05,
        size.width * 0.95,
        size.height * 0.25,
      )
      ..quadraticBezierTo(
        size.width * 0.8,
        size.height * 0.35,
        size.width * 0.7,
        size.height * 0.1,
      );
    canvas.drawPath(path1, paint);

    final path2 = Path()
      ..moveTo(size.width * 0.05, size.height * 0.6)
      ..quadraticBezierTo(
        size.width * 0.0,
        size.height * 0.5,
        size.width * 0.1,
        size.height * 0.75,
      )
      ..quadraticBezierTo(
        size.width * 0.15,
        size.height * 0.7,
        size.width * 0.05,
        size.height * 0.6,
      );
    canvas.drawPath(path2, paint);

    final path3 = Path()
      ..moveTo(size.width * 0.6, size.height * 0.8)
      ..quadraticBezierTo(
        size.width * 0.5,
        size.height * 0.7,
        size.width * 0.65,
        size.height * 0.95,
      )
      ..quadraticBezierTo(
        size.width * 0.7,
        size.height * 0.9,
        size.width * 0.6,
        size.height * 0.8,
      );
    canvas.drawPath(path3, paint);

    // Abstract lines
    final linePaint = Paint()
      ..color = const Color(0xFF00D9FF).withOpacity(0.2)
      ..strokeWidth = 1.5
      ..style = PaintingStyle.stroke;

    canvas.drawLine(
      Offset(size.width * 0.15, size.height * 0.2),
      Offset(size.width * 0.85, size.height * 0.6),
      linePaint,
    );

    canvas.drawLine(
      Offset(size.width * 0.3, size.height * 0.4),
      Offset(size.width * 0.9, size.height * 0.8),
      linePaint,
    );
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}

class TechGridPainter extends StatelessWidget {
  const TechGridPainter({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: GridPainter(),
    );
  }
}

class GridPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFF00D9FF).withOpacity(0.2)
      ..strokeWidth = 0.8;

    const double step = 60;

    for (double i = 0; i < size.width; i += step) {
      canvas.drawLine(Offset(i, 0), Offset(i, size.height), paint);
    }
    for (double i = 0; i < size.height; i += step) {
      canvas.drawLine(Offset(0, i), Offset(size.width, i), paint);
    }
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}

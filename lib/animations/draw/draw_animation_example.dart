import 'dart:math' as math;
import 'package:flutter/material.dart';

/// Расширенный пример DrawAnimation с несколькими эффектами
/// 
/// Специфика работы:
/// - Комбинирует несколько анимаций в одном CustomPainter
/// - Использует математические функции для создания сложных паттернов
/// - Можно анимировать цвета, формы, позиции одновременно
/// - Требует оптимизации shouldRepaint для производительности
/// - Идеально для создания уникальных визуальных эффектов
class DrawAnimationExample extends StatefulWidget {
  const DrawAnimationExample({super.key});

  @override
  State<DrawAnimationExample> createState() => _DrawAnimationExampleState();
}

class _DrawAnimationExampleState extends State<DrawAnimationExample>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 4),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return CustomPaint(
          painter: _SpiralPainter(_controller.value),
          size: Size.infinite,
        );
      },
    );
  }
}

class _SpiralPainter extends CustomPainter {
  _SpiralPainter(this.animationValue);

  final double animationValue;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final maxRadius = math.min(size.width, size.height) / 2;

    // Анимированный цвет
    final hue = (animationValue * 360) % 360;
    final color = HSVColor.fromAHSV(1.0, hue, 0.8, 0.9).toColor();

    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3.0;

    final path = Path();
    final numPoints = 200;

    for (int i = 0; i < numPoints; i++) {
      final t = i / numPoints;
      final angle = t * 4 * math.pi + animationValue * 2 * math.pi;
      final radius = t * maxRadius;

      final x = center.dx + radius * math.cos(angle);
      final y = center.dy + radius * math.sin(angle);

      if (i == 0) {
        path.moveTo(x, y);
      } else {
        path.lineTo(x, y);
      }
    }

    canvas.drawPath(path, paint);

    // Добавляем анимированную точку на конце спирали
    final endAngle = 4 * math.pi + animationValue * 2 * math.pi;
    final endRadius = maxRadius;
    final endPoint = Offset(
      center.dx + endRadius * math.cos(endAngle),
      center.dy + endRadius * math.sin(endAngle),
    );

    final pointPaint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.fill;

    canvas.drawCircle(endPoint, 8, pointPaint);
  }

  @override
  bool shouldRepaint(_SpiralPainter oldDelegate) {
    return oldDelegate.animationValue != animationValue;
  }
}


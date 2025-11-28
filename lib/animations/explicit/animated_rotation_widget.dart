import 'package:flutter/material.dart';

/// Явная анимация вращения с использованием AnimationController
/// 
/// Специфика работы:
/// - Требует StatefulWidget с SingleTickerProviderStateMixin
/// - AnimationController управляет жизненным циклом анимации
/// - Tween определяет диапазон значений (0.0 до 1.0 для поворота)
/// - AnimatedBuilder перестраивает виджет только при изменении значения
/// - Необходимо явно запускать/останавливать анимацию
/// - Требует dispose для освобождения ресурсов
class AnimatedRotationWidget extends StatefulWidget {
  const AnimatedRotationWidget({
    super.key,
    required this.child,
    this.duration = const Duration(seconds: 2),
    this.repeat = true,
  });

  final Widget child;
  final Duration duration;
  final bool repeat;

  @override
  State<AnimatedRotationWidget> createState() =>
      _AnimatedRotationWidgetState();
}

class _AnimatedRotationWidgetState extends State<AnimatedRotationWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: widget.duration,
    );

    _animation = Tween<double>(
      begin: 0.0,
      end: 2 * 3.14159, // 360 градусов в радианах
    ).animate(_controller);

    if (widget.repeat) {
      _controller.repeat();
    } else {
      _controller.forward();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        return Transform.rotate(
          angle: _animation.value,
          child: widget.child,
        );
      },
    );
  }
}


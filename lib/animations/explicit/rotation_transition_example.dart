import 'package:flutter/material.dart';

/// Пример использования RotationTransition для анимации вращения
/// 
/// Техническая специфика:
/// - RotationTransition - явная анимация, требует Animation<double> для угла
/// - Значение в радианах: 0.0 = без поворота, 2π = полный оборот
/// - Использует Transform.rotate внутри для реализации
/// - Можно комбинировать с другими Transition виджетами
/// - Требует AnimationController для управления временем
class RotationTransitionExample extends StatefulWidget {
  const RotationTransitionExample({super.key});

  @override
  State<RotationTransitionExample> createState() => _RotationTransitionExampleState();
}

class _RotationTransitionExampleState extends State<RotationTransitionExample>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _rotationAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 10),
    );

    _rotationAnimation = Tween<double>(
      begin: 0.0,
      end: 2 * 3.14159, // 360 градусов
    ).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.linear,
      ),
    );

    _controller.repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: RotationTransition(
        turns: _rotationAnimation,
        child: Container(
          width: 100,
          height: 100,
          decoration: BoxDecoration(
            color: Colors.orange,
            borderRadius: BorderRadius.circular(12),
          ),
          child: const Icon(
            Icons.refresh,
            color: Colors.white,
            size: 50,
          ),
        ),
      ),
    );
  }
}


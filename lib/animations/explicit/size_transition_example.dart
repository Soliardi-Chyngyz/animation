import 'package:flutter/material.dart';

/// Пример использования SizeTransition для анимации размера
///
/// Техническая специфика:
/// - SizeTransition - явная анимация, требует Animation<double> для размера
/// - Значение от 0.0 до 1.0 определяет процент размера
/// - Можно анимировать widthFactor и heightFactor отдельно
/// - Использует FractionallySizedBox внутри для реализации
/// - Требует AnimationController для управления временем
class SizeTransitionExample extends StatefulWidget {
  const SizeTransitionExample({super.key});

  @override
  State<SizeTransitionExample> createState() => _SizeTransitionExampleState();
}

class _SizeTransitionExampleState extends State<SizeTransitionExample> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _sizeAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: const Duration(milliseconds: 2000));

    _sizeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));

    _controller.repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SizeTransition(
        sizeFactor: _sizeAnimation,
        axis: Axis.vertical,
        child: Container(
          width: 120,
          height: 120,
          decoration: BoxDecoration(
            color: Colors.cyan,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [BoxShadow(color: Colors.cyan.withOpacity(0.5), blurRadius: 20, spreadRadius: 5)],
          ),
          child: const Icon(Icons.expand_more, color: Colors.white, size: 60),
        ),
      ),
    );
  }
}

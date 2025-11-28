import 'package:flutter/material.dart';

/// Пример использования AlignTransition для анимации позиции
/// 
/// Техническая специфика:
/// - AlignTransition - явная анимация, требует Animation<AlignmentGeometry>
/// - Работает с Alignment, AlignmentDirectional для позиционирования
/// - Использует AnimationController для управления временем
/// - Перестраивается только при изменении значения Animation
/// - Оптимизирован для анимации позиции дочернего виджета
class AlignTransitionExample extends StatefulWidget {
  const AlignTransitionExample({super.key});

  @override
  State<AlignTransitionExample> createState() => _AlignTransitionExampleState();
}

class _AlignTransitionExampleState extends State<AlignTransitionExample>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<AlignmentGeometry> _alignmentAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    );

    // Анимация позиции через Alignment
    _alignmentAnimation = AlignmentTween(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    ).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.easeInOutCubic,
      ),
    );

    _controller.repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.grey[200],
      child: AlignTransition(
        alignment: _alignmentAnimation,
        child: Container(
          width: 80,
          height: 80,
          decoration: BoxDecoration(
            color: Colors.deepOrange,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.3),
                blurRadius: 8,
                spreadRadius: 2,
              ),
            ],
          ),
          child: const Icon(
            Icons.rocket_launch,
            color: Colors.white,
            size: 40,
          ),
        ),
      ),
    );
  }
}


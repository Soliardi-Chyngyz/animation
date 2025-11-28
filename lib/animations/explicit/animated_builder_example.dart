import 'package:flutter/material.dart';

/// Пример использования AnimatedBuilder для явной анимации
/// 
/// Техническая специфика:
/// - AnimatedBuilder - это виджет, который перестраивается при изменении Animation
/// - Не требует перестройки всего дерева виджетов, только builder функции
/// - Оптимизирован для производительности через параметр child
/// - Работает с любым типом Animation (Animation<double>, Animation<Color>, etc.)
/// - Используется внутри StatefulWidget с AnimationController
class AnimatedBuilderExample extends StatefulWidget {
  const AnimatedBuilderExample({super.key});

  @override
  State<AnimatedBuilderExample> createState() => _AnimatedBuilderExampleState();
}

class _AnimatedBuilderExampleState extends State<AnimatedBuilderExample>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _sizeAnimation;
  late Animation<Color?> _colorAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    );

    // Анимация размера
    _sizeAnimation = Tween<double>(
      begin: 50.0,
      end: 150.0,
    ).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.easeInOut,
      ),
    );

    // Анимация цвета
    _colorAnimation = ColorTween(
      begin: Colors.blue,
      end: Colors.purple,
    ).animate(_controller);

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
      child: AnimatedBuilder(
        animation: _controller,
        // child передается в builder и не перестраивается
        child: const Icon(Icons.star, color: Colors.white),
        builder: (context, child) {
          return Container(
            width: _sizeAnimation.value,
            height: _sizeAnimation.value,
            decoration: BoxDecoration(
              color: _colorAnimation.value,
              shape: BoxShape.circle,
            ),
            child: child,
          );
        },
      ),
    );
  }
}


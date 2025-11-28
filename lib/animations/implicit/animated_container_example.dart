import 'package:flutter/material.dart';

/// Неявная анимация с использованием AnimatedContainer
/// 
/// Специфика работы:
/// - Автоматически анимирует изменения свойств (width, height, color, etc.)
/// - Не требует AnimationController или StatefulWidget с mixin
/// - Просто изменяем свойства и Flutter автоматически анимирует переход
/// - Можно настроить duration и curve через параметры
/// - Меньше кода, но меньше контроля над анимацией
class AnimatedContainerExample extends StatefulWidget {
  const AnimatedContainerExample({super.key});

  @override
  State<AnimatedContainerExample> createState() =>
      _AnimatedContainerExampleState();
}

class _AnimatedContainerExampleState extends State<AnimatedContainerExample> {
  bool _isExpanded = false;
  Color _color = Colors.blue;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        setState(() {
          _isExpanded = !_isExpanded;
          _color = _isExpanded ? Colors.purple : Colors.blue;
        });
      },
      child: Center(
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 500),
          curve: Curves.easeInOut,
          width: _isExpanded ? 200 : 100,
          height: _isExpanded ? 200 : 100,
          decoration: BoxDecoration(
            color: _color,
            borderRadius: BorderRadius.circular(_isExpanded ? 20 : 50),
          ),
          child: const Center(
            child: Text(
              'Нажми меня',
              style: TextStyle(color: Colors.white),
            ),
          ),
        ),
      ),
    );
  }
}


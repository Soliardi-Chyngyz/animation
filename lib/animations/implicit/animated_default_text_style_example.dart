import 'package:flutter/material.dart';

/// Пример использования AnimatedDefaultTextStyle для неявной анимации стиля текста
/// 
/// Техническая специфика:
/// - AnimatedDefaultTextStyle - неявная анимация, автоматически анимирует изменения стиля текста
/// - Не требует AnimationController
/// - Просто изменяем TextStyle и Flutter автоматически анимирует переход
/// - Анимирует размер, цвет, вес шрифта и другие свойства
/// - Можно настроить duration и curve через параметры
class AnimatedDefaultTextStyleExample extends StatefulWidget {
  const AnimatedDefaultTextStyleExample({super.key});

  @override
  State<AnimatedDefaultTextStyleExample> createState() =>
      _AnimatedDefaultTextStyleExampleState();
}

class _AnimatedDefaultTextStyleExampleState
    extends State<AnimatedDefaultTextStyleExample> {
  bool _isLarge = false;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          AnimatedDefaultTextStyle(
            duration: const Duration(milliseconds: 500),
            curve: Curves.easeInOut,
            style: TextStyle(
              fontSize: _isLarge ? 48 : 24,
              fontWeight: _isLarge ? FontWeight.bold : FontWeight.normal,
              color: _isLarge ? Colors.purple : Colors.blue,
            ),
            child: const Text('Анимированный текст'),
          ),
          const SizedBox(height: 24),
          ElevatedButton(
            onPressed: () {
              setState(() {
                _isLarge = !_isLarge;
              });
            },
            child: Text(_isLarge ? 'Уменьшить' : 'Увеличить'),
          ),
        ],
      ),
    );
  }
}


import 'package:flutter/material.dart';

/// Пример использования AnimatedOpacity для неявной анимации прозрачности
/// 
/// Техническая специфика:
/// - AnimatedOpacity - неявная анимация, автоматически анимирует изменения opacity
/// - Не требует AnimationController или StatefulWidget с mixin
/// - Просто изменяем значение opacity и Flutter автоматически анимирует переход
/// - Значение от 0.0 (прозрачный) до 1.0 (непрозрачный)
/// - Можно настроить duration и curve через параметры
class AnimatedOpacityExample extends StatefulWidget {
  const AnimatedOpacityExample({super.key});

  @override
  State<AnimatedOpacityExample> createState() => _AnimatedOpacityExampleState();
}

class _AnimatedOpacityExampleState extends State<AnimatedOpacityExample> {
  double _opacity = 1.0;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          AnimatedOpacity(
            opacity: _opacity,
            duration: const Duration(milliseconds: 500),
            curve: Curves.easeInOut,
            child: Container(
              width: 150,
              height: 150,
              decoration: BoxDecoration(
                color: Colors.blue,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.blue.withOpacity(0.5),
                    blurRadius: 20,
                    spreadRadius: 5,
                  ),
                ],
              ),
              child: const Icon(
                Icons.visibility,
                color: Colors.white,
                size: 70,
              ),
            ),
          ),
          const SizedBox(height: 24),
          ElevatedButton(
            onPressed: () {
              setState(() {
                _opacity = _opacity == 1.0 ? 0.0 : 1.0;
              });
            },
            child: Text(_opacity == 1.0 ? 'Скрыть' : 'Показать'),
          ),
        ],
      ),
    );
  }
}


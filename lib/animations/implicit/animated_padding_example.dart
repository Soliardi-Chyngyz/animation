import 'package:flutter/material.dart';

/// Пример использования AnimatedPadding для неявной анимации отступов
/// 
/// Техническая специфика:
/// - AnimatedPadding - неявная анимация, автоматически анимирует изменения padding
/// - Не требует AnimationController
/// - Просто изменяем значение padding и Flutter автоматически анимирует переход
/// - Можно анимировать все стороны (all) или отдельно (left, top, right, bottom)
/// - Можно настроить duration и curve через параметры
class AnimatedPaddingExample extends StatefulWidget {
  const AnimatedPaddingExample({super.key});

  @override
  State<AnimatedPaddingExample> createState() => _AnimatedPaddingExampleState();
}

class _AnimatedPaddingExampleState extends State<AnimatedPaddingExample> {
  double _padding = 20.0;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          AnimatedPadding(
            padding: EdgeInsets.all(_padding),
            duration: const Duration(milliseconds: 500),
            curve: Curves.easeInOut,
            child: Container(
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                color: Colors.green,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(
                Icons.square,
                color: Colors.white,
                size: 50,
              ),
            ),
          ),
          const SizedBox(height: 24),
          ElevatedButton(
            onPressed: () {
              setState(() {
                _padding = _padding == 20.0 ? 60.0 : 20.0;
              });
            },
            child: const Text('Изменить отступ'),
          ),
        ],
      ),
    );
  }
}


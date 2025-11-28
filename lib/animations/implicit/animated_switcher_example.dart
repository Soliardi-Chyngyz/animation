import 'package:flutter/material.dart';

/// Пример использования AnimatedSwitcher для неявной анимации переключения виджетов
/// 
/// Техническая специфика:
/// - AnimatedSwitcher - неявная анимация, автоматически анимирует переключение между виджетами
/// - Не требует AnimationController
/// - Просто изменяем child виджет и Flutter автоматически анимирует переход
/// - Использует FadeTransition по умолчанию
/// - Можно настроить transitionBuilder для кастомных переходов
/// - Требует уникальный key для каждого child виджета
class AnimatedSwitcherExample extends StatefulWidget {
  const AnimatedSwitcherExample({super.key});

  @override
  State<AnimatedSwitcherExample> createState() => _AnimatedSwitcherExampleState();
}

class _AnimatedSwitcherExampleState extends State<AnimatedSwitcherExample> {
  int _counter = 0;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 500),
            transitionBuilder: (child, animation) {
              return ScaleTransition(
                scale: animation,
                child: child,
              );
            },
            child: Container(
              key: ValueKey(_counter),
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                color: _counter % 2 == 0 ? Colors.purple : Colors.teal,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: (_counter % 2 == 0 ? Colors.purple : Colors.teal)
                        .withOpacity(0.5),
                    blurRadius: 20,
                    spreadRadius: 5,
                  ),
                ],
              ),
              child: Center(
                child: Text(
                  '$_counter',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 48,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 24),
          ElevatedButton(
            onPressed: () {
              setState(() {
                _counter++;
              });
            },
            child: const Text('Увеличить'),
          ),
        ],
      ),
    );
  }
}


import 'package:flutter/material.dart';

/// Пример использования AnimatedCrossFade для неявной анимации перекрестного затухания
/// 
/// Техническая специфика:
/// - AnimatedCrossFade - неявная анимация, автоматически анимирует переключение между двумя виджетами
/// - Не требует AnimationController
/// - Просто изменяем crossFadeState и Flutter автоматически анимирует переход
/// - Создает эффект перекрестного затухания (один виджет исчезает, другой появляется)
/// - Можно настроить duration, curve и размеры виджетов
class AnimatedCrossFadeExample extends StatefulWidget {
  const AnimatedCrossFadeExample({super.key});

  @override
  State<AnimatedCrossFadeExample> createState() => _AnimatedCrossFadeExampleState();
}

class _AnimatedCrossFadeExampleState extends State<AnimatedCrossFadeExample> {
  bool _showFirst = true;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          AnimatedCrossFade(
            firstChild: Container(
              width: 150,
              height: 150,
              decoration: BoxDecoration(
                color: Colors.blue,
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Icon(
                Icons.star,
                color: Colors.white,
                size: 70,
              ),
            ),
            secondChild: Container(
              width: 150,
              height: 150,
              decoration: BoxDecoration(
                color: Colors.red,
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Icon(
                Icons.favorite,
                color: Colors.white,
                size: 70,
              ),
            ),
            crossFadeState:
                _showFirst ? CrossFadeState.showFirst : CrossFadeState.showSecond,
            duration: const Duration(milliseconds: 500),
          ),
          const SizedBox(height: 24),
          ElevatedButton(
            onPressed: () {
              setState(() {
                _showFirst = !_showFirst;
              });
            },
            child: Text(_showFirst ? 'Показать второй' : 'Показать первый'),
          ),
        ],
      ),
    );
  }
}


import 'package:flutter/material.dart';

/// Пример использования AnimatedSize для неявной анимации размера
/// 
/// Техническая специфика:
/// - AnimatedSize - неявная анимация, автоматически анимирует изменения размера виджета
/// - Не требует AnimationController
/// - Просто изменяем размер дочернего виджета и Flutter автоматически анимирует переход
/// - Использует SizeTransition внутри для реализации
/// - Можно настроить duration и curve через параметры
/// - Требует ClipBehavior для правильной работы
class AnimatedSizeExample extends StatefulWidget {
  const AnimatedSizeExample({super.key});

  @override
  State<AnimatedSizeExample> createState() => _AnimatedSizeExampleState();
}

class _AnimatedSizeExampleState extends State<AnimatedSizeExample> {
  bool _isExpanded = false;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          AnimatedSize(
            duration: const Duration(milliseconds: 500),
            curve: Curves.easeInOut,
            child: Container(
              width: _isExpanded ? 200 : 100,
              height: _isExpanded ? 200 : 100,
              decoration: BoxDecoration(
                color: Colors.indigo,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.indigo.withOpacity(0.5),
                    blurRadius: 20,
                    spreadRadius: 5,
                  ),
                ],
              ),
              child: const Icon(
                Icons.expand,
                color: Colors.white,
                size: 50,
              ),
            ),
          ),
          const SizedBox(height: 24),
          ElevatedButton(
            onPressed: () {
              setState(() {
                _isExpanded = !_isExpanded;
              });
            },
            child: Text(_isExpanded ? 'Уменьшить' : 'Увеличить'),
          ),
        ],
      ),
    );
  }
}


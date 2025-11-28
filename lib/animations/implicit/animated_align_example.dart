import 'package:flutter/material.dart';

/// Пример использования AnimatedAlign для неявной анимации позиции
/// 
/// Техническая специфика:
/// - AnimatedAlign - неявная анимация, автоматически анимирует изменения alignment
/// - Не требует AnimationController
/// - Просто изменяем значение alignment и Flutter автоматически анимирует переход
/// - Работает с Alignment и AlignmentDirectional
/// - Можно настроить duration и curve через параметры
class AnimatedAlignExample extends StatefulWidget {
  const AnimatedAlignExample({super.key});

  @override
  State<AnimatedAlignExample> createState() => _AnimatedAlignExampleState();
}

class _AnimatedAlignExampleState extends State<AnimatedAlignExample> {
  Alignment _alignment = Alignment.topLeft;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 300,
            height: 300,
            color: Colors.grey[200],
            child: AnimatedAlign(
              alignment: _alignment,
              duration: const Duration(milliseconds: 800),
              curve: Curves.easeInOutCubic,
              child: Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  color: Colors.orange,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.orange.withOpacity(0.5),
                      blurRadius: 15,
                      spreadRadius: 3,
                    ),
                  ],
                ),
                child: const Icon(
                  Icons.navigation,
                  color: Colors.white,
                  size: 40,
                ),
              ),
            ),
          ),
          const SizedBox(height: 24),
          Wrap(
            spacing: 8,
            children: [
              ElevatedButton(
                onPressed: () => setState(() => _alignment = Alignment.topLeft),
                child: const Text('Верх-Лево'),
              ),
              ElevatedButton(
                onPressed: () => setState(() => _alignment = Alignment.topRight),
                child: const Text('Верх-Право'),
              ),
              ElevatedButton(
                onPressed: () => setState(() => _alignment = Alignment.bottomLeft),
                child: const Text('Низ-Лево'),
              ),
              ElevatedButton(
                onPressed: () => setState(() => _alignment = Alignment.bottomRight),
                child: const Text('Низ-Право'),
              ),
              ElevatedButton(
                onPressed: () => setState(() => _alignment = Alignment.center),
                child: const Text('Центр'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}


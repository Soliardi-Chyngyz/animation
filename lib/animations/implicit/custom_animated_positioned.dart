import 'package:flutter/material.dart';

/// Кастомная неявная анимация с использованием AnimatedPositioned
/// 
/// Специфика работы:
/// - Анимирует изменение позиции виджета автоматически
/// - Работает только внутри Stack
/// - Не требует явного управления анимацией
/// - Просто изменяем значения top, left, right, bottom
/// - Flutter автоматически создает плавный переход между значениями
class CustomAnimatedPositioned extends StatefulWidget {
  const CustomAnimatedPositioned({super.key});

  @override
  State<CustomAnimatedPositioned> createState() =>
      _CustomAnimatedPositionedState();
}

class _CustomAnimatedPositionedState extends State<CustomAnimatedPositioned> {
  double _left = 0;
  double _top = 0;
  bool _isTopLeft = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          AnimatedPositioned(
            duration: const Duration(milliseconds: 800),
            curve: Curves.easeInOutCubic,
            left: _left,
            top: _top,
            child: GestureDetector(
              onTap: () {
                setState(() {
                  if (_isTopLeft) {
                    _left = MediaQuery.of(context).size.width - 100;
                    _top = MediaQuery.of(context).size.height - 200;
                  } else {
                    _left = 0;
                    _top = 0;
                  }
                  _isTopLeft = !_isTopLeft;
                });
              },
              child: Container(
                width: 100,
                height: 100,
                decoration: BoxDecoration(
                  color: Colors.deepOrange,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.3),
                      blurRadius: 10,
                      spreadRadius: 2,
                    ),
                  ],
                ),
                child: const Center(
                  child: Text(
                    'Перемести',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}


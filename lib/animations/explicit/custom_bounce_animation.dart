import 'package:flutter/material.dart';

/// Кастомная явная анимация с эффектом отскока
/// 
/// Специфика работы:
/// - Использует CurvedAnimation с Curves.bounceOut для эффекта отскока
/// - Позволяет контролировать начальное и конечное значение через Tween
/// - AnimationController управляет временем анимации
/// - Можно запускать анимацию вперед/назад программно
/// - Поддерживает обратный вызов при завершении анимации
class CustomBounceAnimation extends StatefulWidget {
  const CustomBounceAnimation({
    super.key,
    required this.child,
    this.duration = const Duration(milliseconds: 800),
    this.onComplete,
  });

  final Widget child;
  final Duration duration;
  final VoidCallback? onComplete;

  @override
  State<CustomBounceAnimation> createState() => _CustomBounceAnimationState();
}

class _CustomBounceAnimationState extends State<CustomBounceAnimation>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;
  late Animation<double> _opacityAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: widget.duration,
    );

    // Анимация масштаба с эффектом отскока
    _scaleAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.bounceOut,
      ),
    );

    // Анимация прозрачности
    _opacityAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.easeIn,
      ),
    );

    _controller.addStatusListener((status) {
      if (status == AnimationStatus.completed && widget.onComplete != null) {
        widget.onComplete!();
      }
    });

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void restart() {
    _controller.reset();
    _controller.forward();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return Opacity(
          opacity: _opacityAnimation.value,
          child: Transform.scale(
            scale: _scaleAnimation.value,
            child: widget.child,
          ),
        );
      },
    );
  }
}

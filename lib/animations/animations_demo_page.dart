import 'package:flutter/material.dart';
import 'package:tasks/animations/explicit/animated_rotation_widget.dart';
import 'package:tasks/animations/explicit/custom_bounce_animation.dart';
import 'package:tasks/animations/implicit/animated_container_example.dart';
import 'package:tasks/animations/implicit/custom_animated_positioned.dart';
import 'package:tasks/animations/draw/custom_painter_animation.dart';
import 'package:tasks/animations/draw/draw_animation_example.dart';

/// Демонстрационная страница со всеми типами анимаций
class AnimationsDemoPage extends StatelessWidget {
  const AnimationsDemoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Демо анимаций'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildSection(
            context,
            'Явные анимации',
            [
              _buildCard(
                context,
                'Анимация вращения',
                'Простая явная анимация с AnimationController',
                const _RotationDemo(),
              ),
              _buildCard(
                context,
                'Анимация отскока',
                'Кастомная явная анимация с эффектом bounce',
                const _BounceDemo(),
              ),
            ],
          ),
          const SizedBox(height: 24),
          _buildSection(
            context,
            'Неявные анимации',
            [
              _buildCard(
                context,
                'AnimatedContainer',
                'Автоматическая анимация изменения свойств',
                const AnimatedContainerExample(),
              ),
              _buildCard(
                context,
                'AnimatedPositioned',
                'Анимация позиции виджета',
                const CustomAnimatedPositioned(),
              ),
            ],
          ),
          const SizedBox(height: 24),
          _buildSection(
            context,
            'Draw Animation',
            [
              _buildCard(
                context,
                'Анимация волны',
                'CustomPainter с анимацией волны',
                const _WaveDemo(),
              ),
              _buildCard(
                context,
                'Анимированная спираль',
                'Сложная анимация с изменением цвета',
                const DrawAnimationExample(),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSection(
    BuildContext context,
    String title,
    List<Widget> children,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: Theme.of(context).textTheme.titleLarge,
        ),
        const SizedBox(height: 12),
        ...children,
      ],
    );
  }

  Widget _buildCard(
    BuildContext context,
    String title,
    String description,
    Widget demo,
  ) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 4),
            Text(
              description,
              style: Theme.of(context).textTheme.bodySmall,
            ),
            const SizedBox(height: 12),
            SizedBox(
              height: 200,
              child: demo,
            ),
          ],
        ),
      ),
    );
  }
}

class _RotationDemo extends StatelessWidget {
  const _RotationDemo();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: AnimatedRotationWidget(
        duration: const Duration(seconds: 2),
        child: Container(
          width: 80,
          height: 80,
          decoration: BoxDecoration(
            color: Colors.blue,
            borderRadius: BorderRadius.circular(8),
          ),
          child: const Icon(
            Icons.refresh,
            color: Colors.white,
            size: 40,
          ),
        ),
      ),
    );
  }
}

class _BounceDemo extends StatelessWidget {
  const _BounceDemo();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: CustomBounceAnimation(
        duration: const Duration(milliseconds: 800),
        child: Container(
          width: 100,
          height: 100,
          decoration: BoxDecoration(
            color: Colors.purple,
            borderRadius: BorderRadius.circular(20),
          ),
          child: const Icon(
            Icons.favorite,
            color: Colors.white,
            size: 50,
          ),
        ),
      ),
    );
  }
}

class _WaveDemo extends StatelessWidget {
  const _WaveDemo();

  @override
  Widget build(BuildContext context) {
    return const CustomPainterAnimation();
  }
}


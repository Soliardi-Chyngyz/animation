import 'package:flutter/material.dart';
import 'package:tasks/animations/draw/custom_painter_animation.dart';

/// Страница с демонстрацией Draw Animation с CustomPainter
class CustomPainterAnimationPage extends StatelessWidget {
  const CustomPainterAnimationPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Draw Animation: Волна'),
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildInfoCard(
                    context,
                    'Описание',
                    'Анимация с использованием CustomPainter и AnimationController',
                  ),
                  const SizedBox(height: 16),
                  _buildSpecsCard(context),
                  const SizedBox(height: 24),
                  _buildCodeExampleCard(context),
                ],
              ),
            ),
          ),
          const SizedBox(
            height: 300,
            child: CustomPainterAnimation(),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoCard(
    BuildContext context,
    String title,
    String description,
  ) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 8),
            Text(
              description,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSpecsCard(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Специфика работы',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 12),
            _buildSpecItem(
              context,
              Icons.brush,
              'CustomPainter позволяет рисовать произвольные формы',
            ),
            _buildSpecItem(
              context,
              Icons.timer,
              'AnimationController управляет временем анимации',
            ),
            _buildSpecItem(
              context,
              Icons.refresh,
              'Перерисовка происходит через setState или AnimatedBuilder',
            ),
            _buildSpecItem(
              context,
              Icons.auto_awesome,
              'Можно создавать сложные графические эффекты',
            ),
            _buildSpecItem(
              context,
              Icons.code,
              'Требует понимания Canvas API',
            ),
            _buildSpecItem(
              context,
              Icons.speed,
              'Требует оптимизации shouldRepaint для производительности',
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSpecItem(BuildContext context, IconData icon, String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 20, color: Theme.of(context).colorScheme.primary),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              text,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCodeExampleCard(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Ключевые методы CustomPainter',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 12),
            _buildMethodItem(
              context,
              'paint(Canvas, Size)',
              'Основной метод для рисования. Вызывается при каждой перерисовке',
            ),
            _buildMethodItem(
              context,
              'shouldRepaint(CustomPainter)',
              'Определяет, нужно ли перерисовывать. Критично для производительности!',
            ),
            const SizedBox(height: 16),
            Text(
              'Canvas API методы',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            _buildCanvasMethod(context, 'drawPath()', 'Рисует путь'),
            _buildCanvasMethod(context, 'drawCircle()', 'Рисует круг'),
            _buildCanvasMethod(context, 'drawRect()', 'Рисует прямоугольник'),
            _buildCanvasMethod(context, 'drawLine()', 'Рисует линию'),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.primaryContainer,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '💡 Важно',
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'В этом примере используется математическая функция sin() для создания волнового эффекта. Значение animationValue изменяется от 0 до 1, создавая плавную анимацию.',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMethodItem(
    BuildContext context,
    String method,
    String description,
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.primaryContainer,
              borderRadius: BorderRadius.circular(4),
            ),
            child: Text(
              method,
              style: TextStyle(
                fontFamily: 'monospace',
                color: Theme.of(context).colorScheme.onPrimaryContainer,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(height: 4),
          Text(
            description,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
        ],
      ),
    );
  }

  Widget _buildCanvasMethod(
    BuildContext context,
    String method,
    String description,
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.secondaryContainer,
              borderRadius: BorderRadius.circular(4),
            ),
            child: Text(
              method,
              style: TextStyle(
                fontFamily: 'monospace',
                fontSize: 12,
                color: Theme.of(context).colorScheme.onSecondaryContainer,
              ),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              description,
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ),
        ],
      ),
    );
  }
}


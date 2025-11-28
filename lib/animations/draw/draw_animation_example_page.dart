import 'package:flutter/material.dart';
import 'package:tasks/animations/draw/draw_animation_example.dart';

/// Страница с демонстрацией расширенного Draw Animation
class DrawAnimationExamplePage extends StatelessWidget {
  const DrawAnimationExamplePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Draw Animation: Спираль'),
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
                    'Расширенный пример DrawAnimation с несколькими эффектами',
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
            height: 400,
            child: DrawAnimationExample(),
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
              Icons.layers,
              'Комбинирует несколько анимаций в одном CustomPainter',
            ),
            _buildSpecItem(
              context,
              Icons.calculate,
              'Использует математические функции для создания сложных паттернов',
            ),
            _buildSpecItem(
              context,
              Icons.palette,
              'Можно анимировать цвета, формы, позиции одновременно',
            ),
            _buildSpecItem(
              context,
              Icons.speed,
              'Требует оптимизации shouldRepaint для производительности',
            ),
            _buildSpecItem(
              context,
              Icons.auto_awesome,
              'Идеально для создания уникальных визуальных эффектов',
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
              'Особенности реализации',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 12),
            _buildFeatureItem(
              context,
              'HSVColor',
              'Используется для плавного изменения цвета по спектру',
            ),
            _buildFeatureItem(
              context,
              'Тригонометрия',
              'sin() и cos() для создания спиральной формы',
            ),
            _buildFeatureItem(
              context,
              'Path API',
              'Создание сложных путей для рисования',
            ),
            _buildFeatureItem(
              context,
              'Оптимизация',
              'shouldRepaint возвращает true только при изменении animationValue',
            ),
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
                    '📐 Математика',
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Спираль создается с помощью полярных координат:\n'
                    '• angle = t * 4π + animationValue * 2π\n'
                    '• radius = t * maxRadius\n'
                    '• x = center.x + radius * cos(angle)\n'
                    '• y = center.y + radius * sin(angle)',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.secondaryContainer,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '🎨 Цветовая анимация',
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Цвет изменяется по HSV модели:\n'
                    '• Hue (оттенок) = animationValue * 360°\n'
                    '• Saturation = 0.8 (насыщенность)\n'
                    '• Value = 0.9 (яркость)',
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

  Widget _buildFeatureItem(
    BuildContext context,
    String feature,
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
              color: Theme.of(context).colorScheme.secondaryContainer,
              borderRadius: BorderRadius.circular(4),
            ),
            child: Text(
              feature,
              style: TextStyle(
                fontFamily: 'monospace',
                color: Theme.of(context).colorScheme.onSecondaryContainer,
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
}


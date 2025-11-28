import 'package:flutter/material.dart';
import 'package:tasks/animations/implicit/custom_animated_positioned.dart';

/// Страница с демонстрацией неявной анимации AnimatedPositioned
class CustomAnimatedPositionedPage extends StatelessWidget {
  const CustomAnimatedPositionedPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Неявная анимация: Positioned'),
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
                    'Кастомная неявная анимация с использованием AnimatedPositioned',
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
            child: CustomAnimatedPositioned(),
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
              Icons.move_up,
              'Анимирует изменение позиции виджета автоматически',
            ),
            _buildSpecItem(
              context,
              Icons.layers,
              'Работает только внутри Stack',
            ),
            _buildSpecItem(
              context,
              Icons.auto_awesome,
              'Не требует явного управления анимацией',
            ),
            _buildSpecItem(
              context,
              Icons.edit_location,
              'Просто изменяем значения top, left, right, bottom',
            ),
            _buildSpecItem(
              context,
              Icons.animation,
              'Flutter автоматически создает плавный переход между значениями',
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
              'Особенности использования',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 12),
            _buildFeatureItem(
              context,
              'Stack обязателен',
              'AnimatedPositioned работает только внутри Stack виджета',
            ),
            _buildFeatureItem(
              context,
              'setState()',
              'Достаточно вызвать setState() с новыми значениями позиции',
            ),
            _buildFeatureItem(
              context,
              'Curves',
              'Можно настроить кривую анимации (easeInOutCubic, bounceOut, etc.)',
            ),
            _buildFeatureItem(
              context,
              'Duration',
              'Настраивается через параметр duration',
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
                    '💡 Подсказка',
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Нажмите на оранжевый квадрат в демонстрации ниже, чтобы увидеть анимацию перемещения',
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


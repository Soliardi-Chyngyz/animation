import 'package:flutter/material.dart';
import 'package:tasks/animations/implicit/animated_container_example.dart';

/// Страница с демонстрацией неявной анимации AnimatedContainer
class AnimatedContainerPage extends StatelessWidget {
  const AnimatedContainerPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Неявная анимация: Container'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildInfoCard(
              context,
              'Описание',
              'Неявная анимация с использованием AnimatedContainer',
            ),
            const SizedBox(height: 16),
            _buildSpecsCard(context),
            const SizedBox(height: 24),
            _buildDemoCard(context),
            const SizedBox(height: 24),
            _buildComparisonCard(context),
          ],
        ),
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
              Icons.auto_awesome,
              'Автоматически анимирует изменения свойств (width, height, color, etc.)',
            ),
            _buildSpecItem(
              context,
              Icons.code_off,
              'Не требует AnimationController или StatefulWidget с mixin',
            ),
            _buildSpecItem(
              context,
              Icons.touch_app,
              'Просто изменяем свойства и Flutter автоматически анимирует переход',
            ),
            _buildSpecItem(
              context,
              Icons.settings,
              'Можно настроить duration и curve через параметры',
            ),
            _buildSpecItem(
              context,
              Icons.info_outline,
              'Меньше кода, но меньше контроля над анимацией',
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

  Widget _buildDemoCard(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Демонстрация',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 16),
            const SizedBox(
              height: 300,
              child: AnimatedContainerExample(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildComparisonCard(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Преимущества неявных анимаций',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 12),
            _buildAdvantageItem(
              context,
              'Простота',
              'Минимальный код для создания анимации',
            ),
            _buildAdvantageItem(
              context,
              'Автоматизация',
              'Flutter сам управляет жизненным циклом',
            ),
            _buildAdvantageItem(
              context,
              'Производительность',
              'Оптимизированы для частых изменений',
            ),
            const SizedBox(height: 16),
            Text(
              'Когда использовать',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            Text(
              '• Простые переходы между состояниями\n'
              '• Анимация изменения размеров, цветов, позиций\n'
              '• UI элементы, которые меняют свои свойства\n'
              '• Когда не нужен сложный контроль над анимацией',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAdvantageItem(
    BuildContext context,
    String title,
    String description,
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            Icons.check_circle,
            color: Theme.of(context).colorScheme.primary,
            size: 20,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: Theme.of(context).textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                ),
                Text(
                  description,
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}


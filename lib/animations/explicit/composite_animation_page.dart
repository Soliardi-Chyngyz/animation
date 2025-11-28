import 'package:flutter/material.dart';
import 'package:tasks/animations/explicit/composite_animation_example.dart';

/// Страница с демонстрацией композитной анимации
class CompositeAnimationPage extends StatelessWidget {
  const CompositeAnimationPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Композитная анимация')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildInfoCard(
              context,
              'Техническое описание',
              'Композитная анимация объединяет несколько анимаций одновременно',
            ),
            const SizedBox(height: 16),
            _buildSpecsCard(context),
            const SizedBox(height: 24),
            _buildDemoCard(context),
            const SizedBox(height: 24),
            _buildTechnicalDetailsCard(context),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoCard(BuildContext context, String title, String description) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 8),
            Text(description, style: Theme.of(context).textTheme.bodyMedium),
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
              'Техническая специфика работы',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 12),
            _buildSpecItem(
              context,
              Icons.layers,
              'Объединяет несколько Animation в один виджет',
            ),
            _buildSpecItem(
              context,
              Icons.timer,
              'Все анимации используют один AnimationController',
            ),
            _buildSpecItem(
              context,
              Icons.tune,
              'Можно применять разные кривые (Curves) для каждой анимации',
            ),
            _buildSpecItem(
              context,
              Icons.speed,
              'Оптимизировано через AnimatedBuilder для перестройки только нужных частей',
            ),
            _buildSpecItem(
              context,
              Icons.auto_awesome,
              'Позволяет создавать сложные визуальные эффекты',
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
          Expanded(child: Text(text, style: Theme.of(context).textTheme.bodyMedium)),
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
            Text('Демонстрация', style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 16),
            const SizedBox(height: 300, child: CompositeAnimationExample()),
          ],
        ),
      ),
    );
  }

  Widget _buildTechnicalDetailsCard(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Технические детали', style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 12),
            _buildDetailItem(
              context,
              'Один контроллер',
              'Все анимации синхронизированы через один AnimationController, что обеспечивает согласованность.',
            ),
            _buildDetailItem(
              context,
              'Разные кривые',
              'Каждая анимация может использовать свою кривую (Curves.elasticOut, Curves.linear, etc.)',
            ),
            _buildDetailItem(
              context,
              'Вложенные Transform',
              'Transform виджеты вкладываются друг в друга для комбинирования эффектов.',
            ),
            _buildDetailItem(
              context,
              'Производительность',
              'AnimatedBuilder перестраивает только builder функцию, не весь виджет.',
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailItem(BuildContext context, String title, String description) {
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
              title,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: Theme.of(context).colorScheme.onPrimaryContainer,
              ),
            ),
          ),
          const SizedBox(height: 4),
          Text(description, style: Theme.of(context).textTheme.bodyMedium),
        ],
      ),
    );
  }
}


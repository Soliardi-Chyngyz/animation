import 'package:flutter/material.dart';
import 'package:tasks/animations/explicit/animated_builder_example.dart';

/// Страница с демонстрацией AnimatedBuilder
class AnimatedBuilderPage extends StatelessWidget {
  const AnimatedBuilderPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('AnimatedBuilder'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildInfoCard(
              context,
              'Техническое описание',
              'AnimatedBuilder - виджет для явной анимации с оптимизацией производительности',
            ),
            const SizedBox(height: 16),
            _buildCodeCard(context),
            const SizedBox(height: 16),
            _buildSpecsCard(context),
            const SizedBox(height: 24),
            _buildDemoCard(context),
            const SizedBox(height: 24),
            _buildTechnicalDetailsCard(context),
            const SizedBox(height: 24),
            _buildCodeExampleCard(context),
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
              'Техническая специфика работы',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 12),
            _buildSpecItem(
              context,
              Icons.build,
              'AnimatedBuilder перестраивается только при изменении Animation',
            ),
            _buildSpecItem(
              context,
              Icons.speed,
              'Оптимизация: параметр child не перестраивается, передается в builder',
            ),
            _buildSpecItem(
              context,
              Icons.code,
              'Работает с любым типом Animation (Animation<double>, Animation<Color>, etc.)',
            ),
            _buildSpecItem(
              context,
              Icons.settings,
              'Требует StatefulWidget с AnimationController',
            ),
            _buildSpecItem(
              context,
              Icons.refresh,
              'Builder функция вызывается при каждом изменении значения Animation',
            ),
            _buildSpecItem(
              context,
              Icons.memory,
              'Эффективнее чем setState() для анимаций, так как не перестраивает все дерево',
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
              child: AnimatedBuilderExample(),
            ),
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
            Text(
              'Архитектура и производительность',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 12),
            _buildDetailItem(
              context,
              'Параметр child',
              'Виджет, переданный в child, не перестраивается при изменении Animation. Это критично для производительности при сложных дочерних виджетах.',
            ),
            _buildDetailItem(
              context,
              'Builder функция',
              'Вызывается только при изменении значения Animation. Должна быть чистой функцией без побочных эффектов.',
            ),
            _buildDetailItem(
              context,
              'Типы Animation',
              'Поддерживает Animation<double>, Animation<Color>, Animation<Alignment>, Animation<Rect> и другие типы.',
            ),
            _buildDetailItem(
              context,
              'Сравнение с setState()',
              'AnimatedBuilder перестраивает только builder функцию, а setState() перестраивает весь build() метод виджета.',
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailItem(
    BuildContext context,
    String title,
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
              title,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: Theme.of(context).colorScheme.onPrimaryContainer,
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

  Widget _buildCodeExampleCard(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Ключевые параметры',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 12),
            _buildParamItem(
              context,
              'animation',
              'Animation<T>',
              'Обязательный. Анимация, изменения которой отслеживаются',
            ),
            _buildParamItem(
              context,
              'builder',
              'Widget Function(BuildContext, Widget?)',
              'Обязательный. Функция, которая строит виджет на основе значения Animation',
            ),
            _buildParamItem(
              context,
              'child',
              'Widget?',
              'Опциональный. Виджет, который передается в builder и не перестраивается',
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildParamItem(
    BuildContext context,
    String param,
    String type,
    String description,
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.secondaryContainer,
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Text(
                  param,
                  style: TextStyle(
                    fontFamily: 'monospace',
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).colorScheme.onSecondaryContainer,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Text(
                type,
                style: TextStyle(
                  fontFamily: 'monospace',
                  fontSize: 12,
                  color: Colors.grey[600],
                ),
              ),
            ],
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

  Widget _buildCodeCard(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Пример кода',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 12),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.grey[900],
                borderRadius: BorderRadius.circular(8),
              ),
              child: SelectableText(
                '''@override
Widget build(BuildContext context) {
  return Center(
    child: AnimatedBuilder(
      animation: _controller,
      // child передается в builder и не перестраивается
      child: const Icon(Icons.star, color: Colors.white),
      builder: (context, child) {
        return Container(
          width: _sizeAnimation.value,
          height: _sizeAnimation.value,
          decoration: BoxDecoration(
            color: _colorAnimation.value,
            shape: BoxShape.circle,
          ),
          child: child,
        );
      },
    ),
  );
}''',
                style: const TextStyle(
                  fontFamily: 'monospace',
                  fontSize: 12,
                  color: Colors.white,
                  height: 1.5,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}


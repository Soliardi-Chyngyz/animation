import 'package:flutter/material.dart';
import 'package:tasks/animations/implicit/animated_cross_fade_example.dart';

class AnimatedCrossFadePage extends StatelessWidget {
  const AnimatedCrossFadePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('AnimatedCrossFade')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildInfoCard(
              context,
              'Техническое описание',
              'AnimatedCrossFade - неявная анимация для перекрестного затухания между виджетами',
            ),
            const SizedBox(height: 16),
            _buildCodeCard(context),
            const SizedBox(height: 16),
            _buildSpecsCard(context),
            const SizedBox(height: 24),
            _buildDemoCard(context),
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

  Widget _buildCodeCard(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Пример кода', style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 12),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.grey[900],
                borderRadius: BorderRadius.circular(8),
              ),
              child: SelectableText(
                '''bool _showFirst = true;

AnimatedCrossFade(
  firstChild: Container(
    width: 150,
    height: 150,
    decoration: BoxDecoration(
      color: Colors.blue,
      borderRadius: BorderRadius.circular(20),
    ),
  ),
  secondChild: Container(
    width: 150,
    height: 150,
    decoration: BoxDecoration(
      color: Colors.red,
      borderRadius: BorderRadius.circular(20),
    ),
  ),
  crossFadeState: _showFirst
      ? CrossFadeState.showFirst
      : CrossFadeState.showSecond,
  duration: const Duration(milliseconds: 500),
),

// Изменение значения
setState(() {
  _showFirst = !_showFirst;
});''',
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
              Icons.auto_awesome,
              'Создает эффект перекрестного затухания (один виджет исчезает, другой появляется)',
            ),
            _buildSpecItem(
              context,
              Icons.swap_horiz,
              'Работает с двумя фиксированными виджетами (firstChild и secondChild)',
            ),
            _buildSpecItem(
              context,
              Icons.tune,
              'crossFadeState определяет, какой виджет показывать',
            ),
            _buildSpecItem(
              context,
              Icons.settings,
              'Можно настроить duration и размеры виджетов',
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
            child: Text(text, style: Theme.of(context).textTheme.bodyMedium),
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
            Text('Демонстрация', style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 16),
            const SizedBox(height: 300, child: AnimatedCrossFadeExample()),
          ],
        ),
      ),
    );
  }
}


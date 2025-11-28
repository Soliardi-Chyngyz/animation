import 'package:flutter/material.dart';
import 'package:tasks/animations/implicit/animated_default_text_style_example.dart';

class AnimatedDefaultTextStylePage extends StatelessWidget {
  const AnimatedDefaultTextStylePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('AnimatedDefaultTextStyle')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildInfoCard(
              context,
              'Техническое описание',
              'AnimatedDefaultTextStyle - неявная анимация для изменения стиля текста',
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
                '''bool _isLarge = false;

AnimatedDefaultTextStyle(
  duration: const Duration(milliseconds: 500),
  curve: Curves.easeInOut,
  style: TextStyle(
    fontSize: _isLarge ? 48 : 24,
    fontWeight: _isLarge
        ? FontWeight.bold
        : FontWeight.normal,
    color: _isLarge ? Colors.purple : Colors.blue,
  ),
  child: const Text('Анимированный текст'),
),

// Изменение значения
setState(() {
  _isLarge = !_isLarge;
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
              'Автоматически анимирует изменения TextStyle без AnimationController',
            ),
            _buildSpecItem(
              context,
              Icons.text_fields,
              'Анимирует размер, цвет, вес шрифта и другие свойства',
            ),
            _buildSpecItem(
              context,
              Icons.settings,
              'Можно настроить duration и curve через параметры',
            ),
            _buildSpecItem(
              context,
              Icons.layers,
              'Применяется ко всем дочерним Text виджетам',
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
            const SizedBox(height: 300, child: AnimatedDefaultTextStyleExample()),
          ],
        ),
      ),
    );
  }
}


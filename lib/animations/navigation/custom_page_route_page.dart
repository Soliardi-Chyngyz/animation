import 'package:flutter/material.dart';
import 'package:tasks/animations/navigation/custom_page_route_example.dart';

/// Страница с демонстрацией кастомных переходов
class CustomPageRoutePage extends StatelessWidget {
  const CustomPageRoutePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Кастомные переходы')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildInfoCard(
              context,
              'Техническое описание',
              'PageRouteBuilder позволяет создать полностью кастомный переход между экранами',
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
              Icons.build,
              'Требует определение transitionsBuilder для анимации',
            ),
            _buildSpecItem(
              context,
              Icons.layers,
              'Можно использовать любые Transition виджеты (Fade, Slide, Scale, etc.)',
            ),
            _buildSpecItem(
              context,
              Icons.timer,
              'transitionDuration определяет длительность анимации',
            ),
            _buildSpecItem(
              context,
              Icons.swap_horiz,
              'reverseTransitionDuration для обратного перехода',
            ),
            _buildSpecItem(
              context,
              Icons.animation,
              'animation и secondaryAnimation предоставляют контроллеры для анимации',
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
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const CustomPageRouteFirstPage(),
                  ),
                );
              },
              child: const Text('Открыть примеры переходов'),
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
            Text('Технические детали', style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 12),
            _buildDetailItem(
              context,
              'pageBuilder',
              'Создает виджет целевого экрана. Принимает context, animation, secondaryAnimation.',
            ),
            _buildDetailItem(
              context,
              'transitionsBuilder',
              'Создает анимацию перехода. animation - для текущего экрана, secondaryAnimation - для предыдущего.',
            ),
            _buildDetailItem(
              context,
              'animation значение',
              'animation.value изменяется от 0.0 (начало) до 1.0 (конец). Используется для Transition виджетов.',
            ),
            _buildDetailItem(
              context,
              'Комбинирование',
              'Можно комбинировать несколько Transition виджетов для сложных эффектов (Rotation + Scale).',
            ),
            _buildDetailItem(
              context,
              'Производительность',
              'PageRouteBuilder оптимизирован для плавных переходов и не влияет на производительность навигации.',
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


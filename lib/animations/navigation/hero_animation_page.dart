import 'package:flutter/material.dart';
import 'package:tasks/animations/navigation/hero_animation_example.dart';

/// Страница с демонстрацией Hero анимации
class HeroAnimationPage extends StatelessWidget {
  const HeroAnimationPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Hero Animation')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildInfoCard(
              context,
              'Техническое описание',
              'Hero - виджет для создания анимации перехода между экранами',
            ),
            const SizedBox(height: 16),
            _buildCodeCard(context),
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
              Icons.tag,
              'Требует одинаковый tag на обоих экранах для связи виджетов',
            ),
            _buildSpecItem(
              context,
              Icons.flight_takeoff,
              'Автоматически создает анимацию полета (fly) между позициями',
            ),
            _buildSpecItem(
              context,
              Icons.navigation,
              'Работает только при навигации через Navigator',
            ),
            _buildSpecItem(
              context,
              Icons.speed,
              'Оптимизирован для плавных переходов между экранами',
            ),
            _buildSpecItem(
              context,
              Icons.transform,
              'Автоматически анимирует размер, позицию и форму виджета',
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
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const HeroAnimationFirstPage(),
                  ),
                );
              },
              child: const Text('Открыть Hero анимацию'),
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.primaryContainer,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                'Нажмите кнопку выше, чтобы увидеть Hero анимацию в действии. '
                'Виджет автоматически анимирует переход между экранами.',
                style: Theme.of(context).textTheme.bodySmall,
              ),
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
              'Технические детали',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 12),
            _buildDetailItem(
              context,
              'Tag идентификатор',
              'Уникальный tag связывает Hero виджеты на разных экранах. Должен быть одинаковым на обоих экранах.',
            ),
            _buildDetailItem(
              context,
              'Автоматическая анимация',
              'Hero автоматически вычисляет начальную и конечную позицию, размер и форму, создавая плавный переход.',
            ),
            _buildDetailItem(
              context,
              'Flight Shuttle',
              'Во время анимации Hero создает временный виджет (shuttle), который летит между экранами.',
            ),
            _buildDetailItem(
              context,
              'Использование',
              'Идеально для списков с деталями, карточек, изображений - когда нужно показать связь между экранами.',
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
          Text(description, style: Theme.of(context).textTheme.bodyMedium),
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
                '''// Первый экран
Hero(
  tag: 'hero-demo', // Уникальный идентификатор
  child: Container(
    width: 100,
    height: 100,
    decoration: BoxDecoration(
      color: Colors.deepPurple,
      borderRadius: BorderRadius.circular(20),
    ),
  ),
),

// Второй экран (тот же tag!)
Hero(
  tag: 'hero-demo', // Должен совпадать!
  child: Container(
    width: 200,
    height: 200,
    decoration: BoxDecoration(
      color: Colors.deepPurple,
      borderRadius: BorderRadius.circular(40),
    ),
  ),
),''',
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

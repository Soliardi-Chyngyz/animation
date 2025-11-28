import 'package:flutter/material.dart';
import 'package:tasks/animations/explicit/animated_rotation_page.dart';
import 'package:tasks/animations/explicit/custom_bounce_page.dart';
import 'package:tasks/animations/explicit/animated_builder_page.dart';
import 'package:tasks/animations/explicit/align_transition_page.dart';
import 'package:tasks/animations/explicit/fade_transition_page.dart';
import 'package:tasks/animations/explicit/scale_transition_page.dart';
import 'package:tasks/animations/explicit/rotation_transition_page.dart';
import 'package:tasks/animations/explicit/slide_transition_page.dart';
import 'package:tasks/animations/explicit/size_transition_page.dart';
import 'package:tasks/animations/explicit/positioned_transition_page.dart';
import 'package:tasks/animations/explicit/composite_animation_page.dart';
import 'package:tasks/animations/implicit/animated_container_page.dart';
import 'package:tasks/animations/implicit/custom_animated_positioned_page.dart';
import 'package:tasks/animations/implicit/animated_opacity_page.dart';
import 'package:tasks/animations/implicit/animated_padding_page.dart';
import 'package:tasks/animations/implicit/animated_align_page.dart';
import 'package:tasks/animations/implicit/animated_switcher_page.dart';
import 'package:tasks/animations/implicit/animated_cross_fade_page.dart';
import 'package:tasks/animations/implicit/animated_size_page.dart';
import 'package:tasks/animations/implicit/animated_default_text_style_page.dart';
import 'package:tasks/animations/draw/custom_painter_animation_page.dart';
import 'package:tasks/animations/draw/draw_animation_example_page.dart';
import 'package:tasks/animations/navigation/hero_animation_page.dart';
import 'package:tasks/animations/navigation/custom_page_route_page.dart';

/// Главная страница со списком всех примеров анимаций
class AnimationsListPage extends StatelessWidget {
  const AnimationsListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Примеры анимаций'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildSection(
            context,
            'Явные анимации',
            Icons.animation,
            Colors.blue,
            [
              _buildAnimationCard(
                context,
                title: 'Анимация вращения',
                description: 'Простая явная анимация с AnimationController',
                icon: Icons.refresh,
                color: Colors.blue,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const AnimatedRotationPage(),
                    ),
                  );
                },
              ),
              _buildAnimationCard(
                context,
                title: 'Анимация отскока',
                description: 'Кастомная явная анимация с эффектом bounce',
                icon: Icons.favorite,
                color: Colors.purple,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const CustomBouncePage(),
                    ),
                  );
                },
              ),
              _buildAnimationCard(
                context,
                title: 'AnimatedBuilder',
                description: 'Оптимизированный виджет для явных анимаций',
                icon: Icons.build,
                color: Colors.indigo,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const AnimatedBuilderPage(),
                    ),
                  );
                },
              ),
              _buildAnimationCard(
                context,
                title: 'AlignTransition',
                description: 'Анимация позиции через Alignment',
                icon: Icons.open_with,
                color: Colors.amber,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const AlignTransitionPage(),
                    ),
                  );
                },
              ),
              _buildAnimationCard(
                context,
                title: 'FadeTransition',
                description: 'Анимация прозрачности виджета',
                icon: Icons.opacity,
                color: Colors.teal,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const FadeTransitionPage(),
                    ),
                  );
                },
              ),
              _buildAnimationCard(
                context,
                title: 'ScaleTransition',
                description: 'Анимация масштаба виджета',
                icon: Icons.aspect_ratio,
                color: Colors.deepPurple,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const ScaleTransitionPage(),
                    ),
                  );
                },
              ),
              _buildAnimationCard(
                context,
                title: 'RotationTransition',
                description: 'Анимация вращения виджета',
                icon: Icons.rotate_right,
                color: Colors.orange,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const RotationTransitionPage(),
                    ),
                  );
                },
              ),
              _buildAnimationCard(
                context,
                title: 'SlideTransition',
                description: 'Анимация скольжения виджета',
                icon: Icons.swipe,
                color: Colors.pink,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const SlideTransitionPage(),
                    ),
                  );
                },
              ),
              _buildAnimationCard(
                context,
                title: 'SizeTransition',
                description: 'Анимация изменения размера',
                icon: Icons.expand,
                color: Colors.cyan,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const SizeTransitionPage(),
                    ),
                  );
                },
              ),
              _buildAnimationCard(
                context,
                title: 'PositionedTransition',
                description: 'Анимация позиции в Stack',
                icon: Icons.my_location,
                color: Colors.indigo,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const PositionedTransitionPage(),
                    ),
                  );
                },
              ),
              _buildAnimationCard(
                context,
                title: 'Композитная анимация',
                description: 'Несколько анимаций одновременно',
                icon: Icons.layers,
                color: Colors.deepOrange,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const CompositeAnimationPage(),
                    ),
                  );
                },
              ),
            ],
          ),
          const SizedBox(height: 24),
          _buildSection(
            context,
            'Анимации навигации',
            Icons.navigation,
            Colors.red,
            [
              _buildAnimationCard(
                context,
                title: 'Hero Animation',
                description: 'Анимация перехода между экранами',
                icon: Icons.flight_takeoff,
                color: Colors.red,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const HeroAnimationPage(),
                    ),
                  );
                },
              ),
              _buildAnimationCard(
                context,
                title: 'Кастомные переходы',
                description: 'PageRouteBuilder с разными эффектами',
                icon: Icons.swap_horiz,
                color: Colors.brown,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const CustomPageRoutePage(),
                    ),
                  );
                },
              ),
            ],
          ),
          const SizedBox(height: 24),
          _buildSection(
            context,
            'Неявные анимации',
            Icons.auto_awesome,
            Colors.green,
            [
              _buildAnimationCard(
                context,
                title: 'AnimatedContainer',
                description: 'Автоматическая анимация изменения свойств',
                icon: Icons.square,
                color: Colors.green,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const AnimatedContainerPage(),
                    ),
                  );
                },
              ),
              _buildAnimationCard(
                context,
                title: 'AnimatedPositioned',
                description: 'Анимация позиции виджета',
                icon: Icons.open_with,
                color: Colors.orange,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                          const CustomAnimatedPositionedPage(),
                    ),
                  );
                },
              ),
              _buildAnimationCard(
                context,
                title: 'AnimatedOpacity',
                description: 'Анимация прозрачности виджета',
                icon: Icons.opacity,
                color: Colors.blue,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const AnimatedOpacityPage(),
                    ),
                  );
                },
              ),
              _buildAnimationCard(
                context,
                title: 'AnimatedPadding',
                description: 'Анимация отступов виджета',
                icon: Icons.format_indent_increase,
                color: Colors.green,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const AnimatedPaddingPage(),
                    ),
                  );
                },
              ),
              _buildAnimationCard(
                context,
                title: 'AnimatedAlign',
                description: 'Анимация позиции через Alignment',
                icon: Icons.align_horizontal_center,
                color: Colors.amber,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const AnimatedAlignPage(),
                    ),
                  );
                },
              ),
              _buildAnimationCard(
                context,
                title: 'AnimatedSwitcher',
                description: 'Анимация переключения виджетов',
                icon: Icons.swap_horiz,
                color: Colors.purple,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const AnimatedSwitcherPage(),
                    ),
                  );
                },
              ),
              _buildAnimationCard(
                context,
                title: 'AnimatedCrossFade',
                description: 'Перекрестное затухание между виджетами',
                icon: Icons.compare_arrows,
                color: Colors.red,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const AnimatedCrossFadePage(),
                    ),
                  );
                },
              ),
              _buildAnimationCard(
                context,
                title: 'AnimatedSize',
                description: 'Анимация изменения размера',
                icon: Icons.aspect_ratio,
                color: Colors.indigo,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const AnimatedSizePage(),
                    ),
                  );
                },
              ),
              _buildAnimationCard(
                context,
                title: 'AnimatedDefaultTextStyle',
                description: 'Анимация стиля текста',
                icon: Icons.text_fields,
                color: Colors.teal,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const AnimatedDefaultTextStylePage(),
                    ),
                  );
                },
              ),
            ],
          ),
          const SizedBox(height: 24),
          _buildSection(
            context,
            'Draw Animation',
            Icons.brush,
            Colors.deepPurple,
            [
              _buildAnimationCard(
                context,
                title: 'Анимация волны',
                description: 'CustomPainter с анимацией волны',
                icon: Icons.water_drop,
                color: Colors.cyan,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const CustomPainterAnimationPage(),
                    ),
                  );
                },
              ),
              _buildAnimationCard(
                context,
                title: 'Анимированная спираль',
                description: 'Сложная анимация с изменением цвета',
                icon: Icons.auto_awesome,
                color: Colors.pink,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const DrawAnimationExamplePage(),
                    ),
                  );
                },
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSection(
    BuildContext context,
    String title,
    IconData icon,
    Color color,
    List<Widget> children,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(icon, color: color, size: 24),
            ),
            const SizedBox(width: 12),
            Text(
              title,
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: color,
                  ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        ...children,
      ],
    );
  }

  Widget _buildAnimationCard(
    BuildContext context, {
    required String title,
    required String description,
    required IconData icon,
    required Color color,
    required VoidCallback onTap,
  }) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 2,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  color: color.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: color, size: 28),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      description,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: Colors.grey[600],
                          ),
                    ),
                  ],
                ),
              ),
              Icon(
                Icons.arrow_forward_ios,
                size: 16,
                color: Colors.grey[400],
              ),
            ],
          ),
        ),
      ),
    );
  }
}


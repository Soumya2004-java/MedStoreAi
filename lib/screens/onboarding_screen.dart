import 'package:flutter/material.dart';

import '../app/route_paths.dart';
import '../widgets/common_widgets.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _controller = PageController();
  int _index = 0;

  static const List<_OnboardingSlide> _slides = [
    _OnboardingSlide(
      title: 'Consult verified doctors instantly',
      subtitle:
          'Browse specialists, start chat/video consults, and get digital prescriptions.',
      icon: Icons.medical_services_outlined,
      colors: [Color(0xFF0C6B67), Color(0xFF39B59D)],
    ),
    _OnboardingSlide(
      title: 'Modern medicine commerce',
      subtitle:
          'Search medicines, compare details, add to cart, and checkout in minutes.',
      icon: Icons.shopping_bag_outlined,
      colors: [Color(0xFF1565C0), Color(0xFF4DB6FF)],
    ),
    _OnboardingSlide(
      title: 'AI prescription scanner',
      subtitle:
          'Upload prescription photo, extract medicines with OCR, and auto-fill your cart.',
      icon: Icons.document_scanner_outlined,
      colors: [Color(0xFF7B5C00), Color(0xFFF0C14B)],
    ),
  ];

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _next() {
    if (_index == _slides.length - 1) {
      Navigator.pushReplacementNamed(context, RoutePaths.welcome);
      return;
    }
    _controller.nextPage(
      duration: const Duration(milliseconds: 280),
      curve: Curves.easeOutCubic,
    );
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Scaffold(
      body: Stack(
        children: [
          const DecorativeBackdrop(style: BackdropStyle.mint),
          SafeArea(
            top: true,
            bottom: false,
            left: false,
            right: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
              child: Column(
                children: [
                  Row(
                    children: [
                      Text('Welcome', style: textTheme.titleLarge),
                      const Spacer(),
                      TextButton(
                        onPressed: () => Navigator.pushReplacementNamed(
                          context,
                          RoutePaths.welcome,
                        ),
                        child: const Text('Skip'),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Expanded(
                    child: PageView.builder(
                      controller: _controller,
                      onPageChanged: (value) => setState(() => _index = value),
                      itemCount: _slides.length,
                      itemBuilder: (context, index) {
                        final slide = _slides[index];
                        return _OnboardingCard(slide: slide);
                      },
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: List.generate(
                      _slides.length,
                      (dotIndex) => Expanded(
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 220),
                          margin: const EdgeInsets.symmetric(horizontal: 3),
                          height: 6,
                          decoration: BoxDecoration(
                            color: _index == dotIndex
                                ? Theme.of(context).colorScheme.primary
                                : Theme.of(context).colorScheme.outlineVariant
                                      .withValues(alpha: 0.6),
                            borderRadius: BorderRadius.circular(99),
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  PrimaryButton(
                    label: _index == _slides.length - 1
                        ? 'Get started'
                        : 'Next',
                    onPressed: _next,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _OnboardingSlide {
  const _OnboardingSlide({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.colors,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final List<Color> colors;
}

class _OnboardingCard extends StatelessWidget {
  const _OnboardingCard({required this.slide});

  final _OnboardingSlide slide;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: slide.colors,
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(28),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.14),
            blurRadius: 22,
            offset: const Offset(0, 12),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 64,
            width: 64,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.22),
              borderRadius: BorderRadius.circular(18),
            ),
            child: Icon(slide.icon, color: Colors.white, size: 34),
          ),
          const Spacer(),
          Text(
            slide.title,
            style: textTheme.displayLarge?.copyWith(
              color: Colors.white,
              fontSize: 36,
              height: 1.08,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            slide.subtitle,
            style: textTheme.bodyLarge?.copyWith(
              color: Colors.white.withValues(alpha: 0.92),
            ),
          ),
        ],
      ),
    );
  }
}

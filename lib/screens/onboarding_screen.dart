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
      label: 'DOCTOR CARE',
      imageAsset: 'assets/Images/03_Doctor_Consultation(2).png',
      colors: [Color(0xFF0C6B67), Color(0xFF39B59D)],
    ),
    _OnboardingSlide(
      title: 'Modern medicine commerce',
      subtitle:
          'Search medicines, compare details, add to cart, and checkout in minutes.',
      label: 'MEDICINE STORE',
      imageAsset: 'assets/Images/02_Medicine_Commerce(2).png',
      colors: [Color(0xFF1565C0), Color(0xFF4DB6FF)],
    ),
    _OnboardingSlide(
      title: 'AI prescription scanner',
      subtitle:
          'Upload prescription photo, extract medicines with OCR, and auto-fill your cart.',
      label: 'SMART SCANNER',
      imageAsset: 'assets/Images/01_AI_Prescription_Scanner(2).png',
      colors: [Color(0xFF7B5C00), Color(0xFFF0C14B)],
    ),
    _OnboardingSlide(
      title: 'Keep track of your health',
      subtitle:
          'Follow your daily activity, sleep, hydration, and important health readings in one place.',
      label: 'HEALTH TRACKER',
      imageAsset: 'assets/Images/04_Health_Tracker(2).png',
      colors: [Color(0xFF3E168D), Color(0xFF8C55E8)],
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
    required this.label,
    required this.imageAsset,
    required this.colors,
  });

  final String title;
  final String subtitle;
  final String label;
  final String imageAsset;
  final List<Color> colors;
}

class _OnboardingCard extends StatelessWidget {
  const _OnboardingCard({required this.slide});

  final _OnboardingSlide slide;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(32),
        boxShadow: [
          BoxShadow(
            color: slide.colors.first.withValues(alpha: 0.26),
            blurRadius: 28,
            offset: const Offset(0, 16),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(32),
        child: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: slide.colors,
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: Stack(
            children: [
              Positioned(
                top: -90,
                right: -60,
                child: _GlowOrb(color: Colors.white.withValues(alpha: 0.13)),
              ),
              Positioned(
                top: 150,
                left: -105,
                child: _GlowOrb(color: Colors.white.withValues(alpha: 0.08)),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(24, 24, 24, 22),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 7,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.16),
                        borderRadius: BorderRadius.circular(99),
                        border: Border.all(
                          color: Colors.white.withValues(alpha: 0.25),
                        ),
                      ),
                      child: Text(
                        slide.label,
                        style: textTheme.labelSmall?.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 1.1,
                        ),
                      ),
                    ),
                    Expanded(
                      child: Center(
                        child: Padding(
                          padding: const EdgeInsets.fromLTRB(8, 6, 8, 0),
                          child: Image.asset(
                            slide.imageAsset,
                            fit: BoxFit.contain,
                            filterQuality: FilterQuality.high,
                          ),
                        ),
                      ),
                    ),
                    Text(
                      slide.title,
                      style: textTheme.headlineMedium?.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.w800,
                        height: 1.08,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      slide.subtitle,
                      style: textTheme.bodyMedium?.copyWith(
                        color: Colors.white.withValues(alpha: 0.9),
                        height: 1.35,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _GlowOrb extends StatelessWidget {
  const _GlowOrb({required this.color});

  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 210,
      height: 210,
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
    );
  }
}

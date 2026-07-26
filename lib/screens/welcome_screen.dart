import 'dart:async';

import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

import '../app/route_paths.dart';
import '../widgets/common_widgets.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Scaffold(
      body: Stack(
        children: [
          const DecorativeBackdrop(style: BackdropStyle.sunrise),
          SafeArea(
            top: true,
            bottom: false,
            left: false,
            right: false,
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: Theme.of(context).colorScheme.surface,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      'MedStoreAI',
                      style: textTheme.titleLarge?.copyWith(fontSize: 18),
                    ),
                  ),
                  const Expanded(child: _WelcomeLottieShowcase()),
                  Text(
                    'Health made\nsimple.',
                    style: textTheme.displayLarge?.copyWith(height: 1.1),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'Order medicines, chat with doctors, and track delivery in one smooth app.',
                    style: textTheme.bodyLarge,
                  ),
                  const SizedBox(height: 16),
                  const Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      InfoChip(label: 'Instant delivery'),
                      InfoChip(label: 'Verified pharmacies'),
                      InfoChip(label: 'Doctor support'),
                    ],
                  ),
                  const SizedBox(height: 24),
                  PrimaryButton(
                    label: 'Sign in',
                    onPressed: () =>
                        Navigator.pushNamed(context, RoutePaths.login),
                  ),
                  const SizedBox(height: 12),
                  SecondaryButton(
                    label: 'Create account',
                    onPressed: () =>
                        Navigator.pushNamed(context, RoutePaths.register),
                  ),
                  const SizedBox(height: 10),
                  Align(
                    alignment: Alignment.center,
                    child: TextButton(
                      onPressed: () => Navigator.pushReplacementNamed(
                        context,
                        RoutePaths.home,
                      ),
                      child: const Text('Skip for now'),
                    ),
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

class _WelcomeLottieShowcase extends StatefulWidget {
  const _WelcomeLottieShowcase();

  @override
  State<_WelcomeLottieShowcase> createState() => _WelcomeLottieShowcaseState();
}

class _WelcomeLottieShowcaseState extends State<_WelcomeLottieShowcase> {
  static const _assets = [
    'assets/lottes/medical_app.json',
    'assets/lottes/doctor.json',
    'assets/lottes/medical_app_2.json',
  ];

  Timer? _timer;
  int _index = 0;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 3), (_) {
      if (!mounted) return;
      setState(() => _index = (_index + 1) % _assets.length);
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        final size = (width * 0.82).clamp(220.0, 330.0);

        return SizedBox(
          width: double.infinity,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 520),
                switchInCurve: Curves.easeOutCubic,
                switchOutCurve: Curves.easeInCubic,
                transitionBuilder: (child, animation) {
                  final curved = CurvedAnimation(
                    parent: animation,
                    curve: Curves.easeOutCubic,
                    reverseCurve: Curves.easeInCubic,
                  );
                  return FadeTransition(
                    opacity: curved,
                    child: SlideTransition(
                      position: Tween<Offset>(
                        begin: const Offset(0.18, 0),
                        end: Offset.zero,
                      ).animate(curved),
                      child: ScaleTransition(
                        scale: Tween<double>(
                          begin: 0.94,
                          end: 1,
                        ).animate(curved),
                        child: child,
                      ),
                    ),
                  );
                },
                child: _WelcomeLottieAsset(
                  key: ValueKey(_assets[_index]),
                  asset: _assets[_index],
                  size: size,
                ),
              ),
              const SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  for (var i = 0; i < _assets.length; i++)
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 260),
                      curve: Curves.easeOutCubic,
                      height: 7,
                      width: i == _index ? 22 : 7,
                      margin: const EdgeInsets.symmetric(horizontal: 3),
                      decoration: BoxDecoration(
                        color: Theme.of(context).colorScheme.primary.withValues(
                          alpha: i == _index ? 0.85 : 0.28,
                        ),
                        borderRadius: BorderRadius.circular(7),
                      ),
                    ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}

class _WelcomeLottieAsset extends StatelessWidget {
  const _WelcomeLottieAsset({
    super.key,
    required this.asset,
    required this.size,
  });

  final String asset;
  final double size;

  @override
  Widget build(BuildContext context) {
    return SizedBox.square(
      dimension: size,
      child: Lottie.asset(asset, fit: BoxFit.contain),
    );
  }
}

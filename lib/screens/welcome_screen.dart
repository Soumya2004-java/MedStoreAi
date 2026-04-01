import 'package:flutter/material.dart';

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
                  const Spacer(),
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

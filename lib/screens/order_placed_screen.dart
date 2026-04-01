import 'package:flutter/material.dart';

import '../app/route_paths.dart';
import '../widgets/common_widgets.dart';

class OrderPlacedScreen extends StatelessWidget {
  const OrderPlacedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          const DecorativeBackdrop(style: BackdropStyle.pearl),
          SafeArea(
            top: true,
            bottom: false,
            left: false,
            right: false,
            child: ListView(
              padding: const EdgeInsets.all(20),
              children: [
                const SizedBox(height: 50),
                TweenAnimationBuilder<double>(
                  tween: Tween(begin: 0.6, end: 1),
                  duration: const Duration(milliseconds: 500),
                  curve: Curves.easeOutBack,
                  builder: (context, value, child) {
                    return Transform.scale(scale: value, child: child);
                  },
                  child: Center(
                    child: Container(
                      height: 110,
                      width: 110,
                      decoration: BoxDecoration(
                        color: Theme.of(context).colorScheme.primary,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.check,
                        color: Colors.white,
                        size: 54,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                Text(
                  'Order placed',
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.displayLarge,
                ),
                const SizedBox(height: 12),
                Text(
                  'Your medicines are confirmed and will arrive soon. Track delivery in real time.',
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodyLarge,
                ),
                const SizedBox(height: 24),
                const OrderDetailCard(),
                const SizedBox(height: 24),
                PrimaryButton(
                  label: 'Back to home',
                  onPressed: () => Navigator.pushNamedAndRemoveUntil(
                    context,
                    RoutePaths.home,
                    (route) => false,
                  ),
                ),
                const SizedBox(height: 10),
                SecondaryButton(
                  label: 'Track order',
                  onPressed: () =>
                      Navigator.pushNamed(context, RoutePaths.orderTracking),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

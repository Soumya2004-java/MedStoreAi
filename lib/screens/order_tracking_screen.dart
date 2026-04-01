import 'package:flutter/material.dart';

import '../widgets/common_widgets.dart';

class OrderTrackingScreen extends StatefulWidget {
  const OrderTrackingScreen({super.key});

  @override
  State<OrderTrackingScreen> createState() => _OrderTrackingScreenState();
}

class _OrderTrackingScreenState extends State<OrderTrackingScreen> {
  int _activeStep = 2;

  static const List<_TrackingStep> _steps = [
    _TrackingStep(
      title: 'Order placed',
      subtitle: 'Payment confirmed and order accepted.',
      timeLabel: '09:25 AM',
    ),
    _TrackingStep(
      title: 'Preparing',
      subtitle: 'Pharmacy is validating and packing medicines.',
      timeLabel: '09:42 AM',
    ),
    _TrackingStep(
      title: 'Out for delivery',
      subtitle: 'Rider is heading to your location.',
      timeLabel: '10:20 AM',
    ),
    _TrackingStep(
      title: 'Delivered',
      subtitle: 'Package delivered successfully.',
      timeLabel: 'Expected by 11:10 AM',
    ),
  ];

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
            child: ListView(
              padding: const EdgeInsets.all(20),
              children: [
                Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.arrow_back),
                      onPressed: () => Navigator.pop(context),
                    ),
                    const SizedBox(width: 6),
                    Text('Track Order', style: textTheme.titleLarge),
                  ],
                ),
                const SizedBox(height: 8),
                const RoundedCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SummaryRow(label: 'Order ID', value: 'MSA-48329'),
                      SummaryRow(label: 'Delivery partner', value: 'Rahul K.'),
                      SummaryRow(label: 'ETA', value: '11:10 AM'),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                RoundedCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Live status', style: textTheme.titleLarge),
                      const SizedBox(height: 12),
                      ...List.generate(_steps.length, (index) {
                        final step = _steps[index];
                        return _TrackingTile(
                          step: step,
                          isComplete: index <= _activeStep,
                          isLast: index == _steps.length - 1,
                        );
                      }),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                RoundedCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Simulation controls', style: textTheme.titleLarge),
                      const SizedBox(height: 8),
                      Text(
                        'Move the timeline to test all order stages in UI.',
                        style: textTheme.bodySmall,
                      ),
                      Slider(
                        value: _activeStep.toDouble(),
                        min: 0,
                        max: (_steps.length - 1).toDouble(),
                        divisions: _steps.length - 1,
                        onChanged: (value) {
                          setState(() => _activeStep = value.round());
                        },
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _TrackingStep {
  const _TrackingStep({
    required this.title,
    required this.subtitle,
    required this.timeLabel,
  });

  final String title;
  final String subtitle;
  final String timeLabel;
}

class _TrackingTile extends StatelessWidget {
  const _TrackingTile({
    required this.step,
    required this.isComplete,
    required this.isLast,
  });

  final _TrackingStep step;
  final bool isComplete;
  final bool isLast;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          children: [
            Container(
              height: 22,
              width: 22,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isComplete ? scheme.primary : scheme.surface,
                border: Border.all(
                  color: isComplete ? scheme.primary : scheme.outline,
                ),
              ),
              child: Icon(
                Icons.check,
                size: 14,
                color: isComplete ? scheme.onPrimary : Colors.transparent,
              ),
            ),
            if (!isLast)
              Container(height: 42, width: 1.8, color: scheme.outlineVariant),
          ],
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        step.title,
                        style: textTheme.bodyMedium?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    Text(step.timeLabel, style: textTheme.bodySmall),
                  ],
                ),
                const SizedBox(height: 3),
                Text(step.subtitle, style: textTheme.bodySmall),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

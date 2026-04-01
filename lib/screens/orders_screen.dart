import 'package:flutter/material.dart';

import '../app/route_paths.dart';
import '../widgets/common_widgets.dart';

class OrdersScreen extends StatelessWidget {
  const OrdersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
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
                Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.arrow_back),
                      onPressed: () => Navigator.pop(context),
                    ),
                    const SizedBox(width: 4),
                    Text('My Orders', style: textTheme.titleLarge),
                  ],
                ),
                const SizedBox(height: 12),
                RoundedCard(
                  child: Column(
                    children: [
                      const SummaryRow(label: 'Order ID', value: 'MSA-48329'),
                      const SummaryRow(
                        label: 'Status',
                        value: 'Out for delivery',
                      ),
                      const SummaryRow(
                        label: 'Placed on',
                        value: 'Today, 9:25 AM',
                      ),
                      const SizedBox(height: 8),
                      SizedBox(
                        width: double.infinity,
                        child: FilledButton(
                          onPressed: () => Navigator.pushNamed(
                            context,
                            RoutePaths.orderTracking,
                          ),
                          child: const Text('Track this order'),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                const RoundedCard(
                  child: Column(
                    children: [
                      SummaryRow(label: 'Order ID', value: 'MSA-48312'),
                      SummaryRow(label: 'Status', value: 'Delivered'),
                      SummaryRow(label: 'Placed on', value: 'Yesterday'),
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

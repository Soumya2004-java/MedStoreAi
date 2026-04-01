import 'package:flutter/material.dart';

import '../app/route_paths.dart';
import '../widgets/common_widgets.dart';

class AiAssistantScreen extends StatelessWidget {
  const AiAssistantScreen({super.key});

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
            child: ScrollTopHide(
              child: ListView(
                padding: const EdgeInsets.all(20),
                children: [
                  Text('AI Assistant', style: textTheme.titleLarge),
                  const SizedBox(height: 6),
                  Text(
                    'Ask health and medicine questions instantly.',
                    style: textTheme.bodyMedium,
                  ),
                  const SizedBox(height: 16),
                  RoundedCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            CircleAvatar(
                              radius: 20,
                              backgroundColor: Theme.of(
                                context,
                              ).colorScheme.primary.withValues(alpha: 0.15),
                              child: Icon(
                                Icons.smart_toy,
                                color: Theme.of(context).colorScheme.primary,
                              ),
                            ),
                            const SizedBox(width: 10),
                            Text('MedStoreAI Bot', style: textTheme.titleLarge),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Text(
                          'I can help with dosage reminders, medicine alternatives, and when to consult a doctor.',
                          style: textTheme.bodyMedium,
                        ),
                        const SizedBox(height: 14),
                        const Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: [
                            InfoChip(label: 'Medicine guidance'),
                            InfoChip(label: 'Symptom tips'),
                            InfoChip(label: 'Refill planning'),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  TextField(
                    decoration: InputDecoration(
                      hintText: 'Type your health question...',
                      prefixIcon: const Icon(Icons.chat_bubble_outline),
                      suffixIcon: IconButton(
                        icon: const Icon(Icons.send),
                        onPressed: () {},
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  PrimaryButton(
                    label: 'Open doctor chat',
                    onPressed: () =>
                        Navigator.pushNamed(context, RoutePaths.doctorChat),
                  ),
                  const SizedBox(height: 12),
                  SecondaryButton(
                    label: 'Browse medicines',
                    onPressed: () =>
                        Navigator.pushNamed(context, RoutePaths.list),
                  ),
                  const SizedBox(height: 12),
                  RoundedCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('AI workflow hub', style: textTheme.titleLarge),
                        const SizedBox(height: 10),
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: [
                            ActionChip(
                              avatar: const Icon(
                                Icons.document_scanner,
                                size: 18,
                              ),
                              label: const Text('Scan prescription'),
                              onPressed: () => Navigator.pushNamed(
                                context,
                                RoutePaths.prescriptionScanner,
                              ),
                            ),
                            ActionChip(
                              avatar: const Icon(
                                Icons.local_shipping,
                                size: 18,
                              ),
                              label: const Text('Track order'),
                              onPressed: () => Navigator.pushNamed(
                                context,
                                RoutePaths.orderTracking,
                              ),
                            ),
                            ActionChip(
                              avatar: const Icon(
                                Icons.inventory_2_outlined,
                                size: 18,
                              ),
                              label: const Text('Admin panel'),
                              onPressed: () => Navigator.pushNamed(
                                context,
                                RoutePaths.adminPanel,
                              ),
                            ),
                          ],
                        ),
                      ],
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

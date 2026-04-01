import 'package:flutter/material.dart';

import '../app/route_paths.dart';
import '../widgets/common_widgets.dart';

class ConsultDoctorScreen extends StatelessWidget {
  const ConsultDoctorScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Scaffold(
      body: Stack(
        children: [
          const DecorativeBackdrop(style: BackdropStyle.ocean),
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
                    Text(
                      'Consult a doctor',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Text(
                  'Get medical guidance from verified doctors in minutes.',
                  style: textTheme.bodyMedium,
                ),
                const SizedBox(height: 16),
                Container(
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFF1C7C54), Color(0xFF9BE8D8)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(22),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.12),
                        blurRadius: 18,
                        offset: const Offset(0, 12),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Talk to a doctor now',
                        style: textTheme.titleLarge?.copyWith(
                          color: Colors.white,
                          fontSize: 22,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Share symptoms, get a care plan, and follow up.',
                        style: textTheme.bodyMedium?.copyWith(
                          color: Colors.white.withValues(alpha: 0.9),
                        ),
                      ),
                      const SizedBox(height: 12),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          _FlowPill(label: '24/7 doctors'),
                          _FlowPill(label: 'Secure chat'),
                          _FlowPill(label: 'HD video'),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 18),
                RoundedCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'How it works',
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: const [
                          Expanded(
                            child: ActionTile(
                              icon: Icons.edit_note,
                              title: 'Describe',
                              subtitle: 'Symptoms',
                            ),
                          ),
                          SizedBox(width: 12),
                          Expanded(
                            child: ActionTile(
                              icon: Icons.people_alt,
                              title: 'Pick',
                              subtitle: 'Doctor',
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      const ActionTile(
                        icon: Icons.video_call,
                        title: 'Start',
                        subtitle: 'Consultation',
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                RoundedCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Popular specialties',
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                      const SizedBox(height: 12),
                      const Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          InfoChip(label: 'General'),
                          InfoChip(label: 'Dermatology'),
                          InfoChip(label: 'Pediatrics'),
                          InfoChip(label: 'ENT'),
                          InfoChip(label: 'Nutrition'),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 18),
                InfoBanner(
                  title: 'Verified doctors',
                  subtitle:
                      'Every profile is vetted for licensing and reviews.',
                  actionLabel: 'View list',
                  onPressed: () =>
                      Navigator.pushNamed(context, RoutePaths.doctorList),
                ),
                const SizedBox(height: 16),
                PrimaryButton(
                  label: 'See doctors',
                  onPressed: () =>
                      Navigator.pushNamed(context, RoutePaths.doctorList),
                ),
                const SizedBox(height: 24),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _FlowPill extends StatelessWidget {
  const _FlowPill({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.2),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.white.withValues(alpha: 0.3)),
      ),
      child: Text(
        label,
        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
          color: Colors.white,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

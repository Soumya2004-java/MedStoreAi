import 'package:flutter/material.dart';

import '../app/route_paths.dart';
import '../models/doctor.dart';
import '../widgets/common_widgets.dart';

class DoctorProfileScreen extends StatelessWidget {
  const DoctorProfileScreen({super.key, required this.doctor});

  final Doctor doctor;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final initials = _initials(doctor.name);
    return Scaffold(
      body: Stack(
        children: [
          const DecorativeBackdrop(style: BackdropStyle.sand),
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
                      'Doctor profile',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                RoundedCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          CircleAvatar(
                            radius: 30,
                            backgroundColor: doctor.avatarColor,
                            child: Text(
                              initials,
                              style: Theme.of(context).textTheme.titleLarge
                                  ?.copyWith(
                                    fontSize: 20,
                                    color: const Color(0xFF2C3A3A),
                                  ),
                            ),
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(doctor.name, style: textTheme.titleLarge),
                                const SizedBox(height: 4),
                                Text(
                                  doctor.specialty,
                                  style: textTheme.bodyMedium,
                                ),
                                const SizedBox(height: 8),
                                RatingBadge(
                                  rating: doctor.rating,
                                  reviews: doctor.reviews,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 14),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          InfoChip(label: '${doctor.experienceYears} yrs exp'),
                          InfoChip(label: doctor.nextAvailable),
                          InfoChip(
                            label: '₹${doctor.fee.toStringAsFixed(0)} consult',
                          ),
                        ],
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
                        'About',
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                      const SizedBox(height: 8),
                      Text(doctor.about, style: textTheme.bodyMedium),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                RoundedCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Languages',
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                      const SizedBox(height: 10),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: doctor.languages
                            .map((lang) => InfoChip(label: lang))
                            .toList(),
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
                        'Consultation options',
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: const [
                          Expanded(
                            child: ActionTile(
                              icon: Icons.chat_bubble_outline,
                              title: 'Secure',
                              subtitle: 'Chat',
                            ),
                          ),
                          SizedBox(width: 12),
                          Expanded(
                            child: ActionTile(
                              icon: Icons.video_call,
                              title: 'HD',
                              subtitle: 'Video',
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 18),
                PrimaryButton(
                  label: 'Start consultation',
                  onPressed: () => Navigator.pushNamed(
                    context,
                    RoutePaths.consultStart,
                    arguments: doctor,
                  ),
                ),
                const SizedBox(height: 12),
                SecondaryButton(
                  label: 'Message doctor',
                  onPressed: () => Navigator.pushNamed(
                    context,
                    RoutePaths.doctorChat,
                    arguments: doctor,
                  ),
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

String _initials(String name) {
  final parts = name.replaceAll('Dr.', '').trim().split(' ');
  if (parts.isEmpty) {
    return '';
  }
  final first = parts.first.isNotEmpty ? parts.first[0] : '';
  final last = parts.length > 1 ? parts.last[0] : '';
  return (first + last).toUpperCase();
}

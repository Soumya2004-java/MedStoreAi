import 'package:flutter/material.dart';

import '../app/route_paths.dart';
import '../widgets/common_widgets.dart';

class DoctorTabScreen extends StatelessWidget {
  const DoctorTabScreen({super.key});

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
            child: ScrollTopHide(
              child: ListView(
                padding: const EdgeInsets.all(20),
                children: [
                  Text('Doctor Care', style: textTheme.titleLarge),
                  const SizedBox(height: 6),
                  Text(
                    'Access doctors, specialists, chats, and prescriptions.',
                    style: textTheme.bodyMedium,
                  ),
                  const SizedBox(height: 16),
                  _DoctorHeroCard(
                    onBrowseDoctors: () =>
                        Navigator.pushNamed(context, RoutePaths.doctorList),
                  ),
                  const SizedBox(height: 16),
                  GridView.count(
                    crossAxisCount: 2,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    childAspectRatio: 1.08,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    children: [
                      _SectionCard(
                        icon: Icons.medical_services_outlined,
                        title: 'Available\nDoctors',
                        subtitle: 'Open doctor list',
                        onTap: () =>
                            Navigator.pushNamed(context, RoutePaths.doctorList),
                      ),
                      _SectionCard(
                        icon: Icons.local_hospital_outlined,
                        title: 'Available\nSpecialists',
                        subtitle: 'Browse specialties',
                        onTap: () =>
                            Navigator.pushNamed(context, RoutePaths.doctorList),
                      ),
                      _SectionCard(
                        icon: Icons.chat_bubble_outline,
                        title: 'Chats',
                        subtitle: 'View all doctor chats',
                        onTap: () => Navigator.pushNamed(
                          context,
                          RoutePaths.doctorChats,
                        ),
                      ),
                      _SectionCard(
                        icon: Icons.picture_as_pdf_outlined,
                        title: 'Prescriptions',
                        subtitle: 'Open PDF records',
                        onTap: () => Navigator.pushNamed(
                          context,
                          RoutePaths.doctorPrescriptions,
                        ),
                      ),
                      _SectionCard(
                        icon: Icons.local_hospital,
                        title: 'Offline Visit',
                        subtitle: 'Book clinic appointment',
                        onTap: () => Navigator.pushNamed(
                          context,
                          RoutePaths.offlineVisit,
                        ),
                      ),
                      _SectionCard(
                        icon: Icons.medical_information_outlined,
                        title: 'Doctor\nDashboard',
                        subtitle: 'Prescription editor',
                        onTap: () => Navigator.pushNamed(
                          context,
                          RoutePaths.doctorDashboard,
                        ),
                      ),
                      _SectionCard(
                        icon: Icons.inventory_2_outlined,
                        title: 'Admin /\nPharmacy',
                        subtitle: 'Ops and inventory',
                        onTap: () =>
                            Navigator.pushNamed(context, RoutePaths.adminPanel),
                      ),
                    ],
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

class _DoctorHeroCard extends StatelessWidget {
  const _DoctorHeroCard({required this.onBrowseDoctors});

  final VoidCallback onBrowseDoctors;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF0E7A6B), Color(0xFF38B6A1)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.12),
            blurRadius: 20,
            offset: const Offset(0, 12),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Doctor care in under 5 minutes',
            style: textTheme.titleLarge?.copyWith(
              color: Colors.white,
              fontSize: 24,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Choose a section below and jump directly to that page.',
            style: textTheme.bodyMedium?.copyWith(
              color: Colors.white.withValues(alpha: 0.9),
            ),
          ),
          const SizedBox(height: 14),
          FilledButton(
            onPressed: onBrowseDoctors,
            style: FilledButton.styleFrom(
              backgroundColor: Colors.white,
              foregroundColor: const Color(0xFF0E7A6B),
            ),
            child: const Text('Browse doctors'),
          ),
        ],
      ),
    );
  }
}

class _SectionCard extends StatelessWidget {
  const _SectionCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: onTap,
        child: RoundedCard(
          borderColor: const Color(0xFF0E7A6B),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 40,
                width: 40,
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.surfaceContainerHighest,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: Theme.of(context).colorScheme.primary),
              ),
              const Spacer(),
              Text(title, style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: 6),
              Text(subtitle, style: Theme.of(context).textTheme.bodySmall),
            ],
          ),
        ),
      ),
    );
  }
}

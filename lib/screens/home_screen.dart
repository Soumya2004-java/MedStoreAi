import 'package:flutter/material.dart';

import '../app/route_paths.dart';
import '../data/demo_medicines.dart';
import '../widgets/common_widgets.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key, this.onOpenStore});

  final VoidCallback? onOpenStore;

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
            child: ScrollTopHide(
              child: ListView(
                padding: const EdgeInsets.all(20),
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('MedStoreAI', style: textTheme.titleLarge),
                            const SizedBox(height: 4),
                            Text(
                              'Good care starts here.',
                              style: textTheme.bodyMedium,
                            ),
                          ],
                        ),
                      ),
                      IconButton(
                        tooltip: 'My profile',
                        icon: const Icon(Icons.account_circle_outlined),
                        onPressed: () => Navigator.pushNamed(
                          context,
                          RoutePaths.patientProfile,
                        ),
                      ),
                      CartIconButton(
                        onPressed: () =>
                            Navigator.pushNamed(context, RoutePaths.cart),
                      ),
                    ],
                  ),
                  const SizedBox(height: 18),
                  _HomeHeroRedesign(
                    onSearch: () =>
                        Navigator.pushNamed(context, RoutePaths.search),
                    onDoctor: () =>
                        Navigator.pushNamed(context, RoutePaths.doctorList),
                  ),
                  const SizedBox(height: 16),
                  GestureDetector(
                    onTap:
                        onOpenStore ??
                        () => Navigator.pushNamed(context, RoutePaths.list),
                    child: const SearchBarCard(),
                  ),
                  const SizedBox(height: 16),
                  Text('Care services', style: textTheme.titleLarge),
                  const SizedBox(height: 12),
                  GridView.count(
                    crossAxisCount: 2,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    childAspectRatio: 1.05,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    children: [
                      _HomeServiceCard(
                        icon: Icons.medical_services_outlined,
                        title: 'Doctors',
                        subtitle: 'View available doctors',
                        onTap: () =>
                            Navigator.pushNamed(context, RoutePaths.doctorList),
                      ),
                      _HomeServiceCard(
                        icon: Icons.chat_bubble_outline,
                        title: 'Chats',
                        subtitle: 'Open doctor chats',
                        onTap: () => Navigator.pushNamed(
                          context,
                          RoutePaths.doctorChats,
                        ),
                      ),
                      _HomeServiceCard(
                        icon: Icons.local_hospital_outlined,
                        title: 'Offline Visit',
                        subtitle: 'Book in-clinic visit',
                        onTap: () => Navigator.pushNamed(
                          context,
                          RoutePaths.offlineVisit,
                        ),
                      ),
                      _HomeServiceCard(
                        icon: Icons.picture_as_pdf_outlined,
                        title: 'Prescriptions',
                        subtitle: 'View PDF prescriptions',
                        onTap: () => Navigator.pushNamed(
                          context,
                          RoutePaths.doctorPrescriptions,
                        ),
                      ),
                      _HomeServiceCard(
                        icon: Icons.document_scanner_outlined,
                        title: 'Scan Rx',
                        subtitle: 'AI scan to digital',
                        onTap: () => Navigator.pushNamed(
                          context,
                          RoutePaths.prescriptionScanner,
                        ),
                      ),
                      _HomeServiceCard(
                        icon: Icons.local_shipping_outlined,
                        title: 'Track Orders',
                        subtitle: 'Live order status',
                        onTap: () => Navigator.pushNamed(
                          context,
                          RoutePaths.orderTracking,
                        ),
                      ),
                      _HomeServiceCard(
                        icon: Icons.receipt_long_outlined,
                        title: 'My Orders',
                        subtitle: 'Order history',
                        onTap: () =>
                            Navigator.pushNamed(context, RoutePaths.orders),
                      ),
                    ],
                  ),
                  const SizedBox(height: 18),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Popular picks', style: textTheme.titleLarge),
                      TextButton(
                        onPressed: () =>
                            Navigator.pushNamed(context, RoutePaths.list),
                        child: const Text('Browse all'),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  SizedBox(
                    height: 220,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemBuilder: (context, index) {
                        final medicine = demoMedicines[index];
                        return SizedBox(
                          width: 180,
                          child: MedicineTile(
                            medicine: medicine,
                            compact: true,
                            onTap: () => Navigator.pushNamed(
                              context,
                              RoutePaths.detail,
                              arguments: medicine,
                            ),
                          ),
                        );
                      },
                      separatorBuilder: (_, _) => const SizedBox(width: 14),
                      itemCount: 4,
                    ),
                  ),
                  const SizedBox(height: 18),
                  RoundedCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Today checklist', style: textTheme.titleLarge),
                        const SizedBox(height: 10),
                        const BulletLine(
                          text: 'Take morning medicines after breakfast.',
                        ),
                        const BulletLine(
                          text:
                              'Upload latest prescription to keep records updated.',
                        ),
                        const BulletLine(
                          text:
                              'Schedule follow-up if symptoms continue for 2+ days.',
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 18),
                  InfoBanner(
                    title: 'Need quick help?',
                    subtitle:
                        'Chat with a doctor, get care guidance, and book visits in minutes.',
                    actionLabel: 'Open doctor care',
                    onPressed: () =>
                        Navigator.pushNamed(context, RoutePaths.doctorList),
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _HomeHeroRedesign extends StatelessWidget {
  const _HomeHeroRedesign({required this.onSearch, required this.onDoctor});

  final VoidCallback onSearch;
  final VoidCallback onDoctor;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF0E766E), Color(0xFF58C9B5)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.12),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Order meds and consult doctors in one place',
            style: textTheme.titleLarge?.copyWith(
              color: Colors.white,
              fontSize: 26,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Fast search, verified pharmacies, and trusted doctor support.',
            style: textTheme.bodyMedium?.copyWith(
              color: Colors.white.withValues(alpha: 0.9),
            ),
          ),
          const SizedBox(height: 12),
          const Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              _HeroTag(label: 'Same-day delivery'),
              _HeroTag(label: 'Verified doctors'),
              _HeroTag(label: 'Secure records'),
            ],
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(
                child: FilledButton(
                  onPressed: onSearch,
                  style: FilledButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: const Color(0xFF0E766E),
                  ),
                  child: const Text('Search medicines'),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: SecondaryButton(
                  label: 'Find doctors',
                  onPressed: onDoctor,
                  inverted: true,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _HeroTag extends StatelessWidget {
  const _HeroTag({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white.withValues(alpha: 0.3)),
      ),
      child: Text(
        label,
        style: Theme.of(context).textTheme.bodySmall?.copyWith(
          color: Colors.white,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

class _HomeServiceCard extends StatelessWidget {
  const _HomeServiceCard({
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
    final scheme = Theme.of(context).colorScheme;
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: RoundedCard(
          borderColor: const Color(0xFF0E7A6B),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(icon, color: scheme.primary),
              const Spacer(),
              Text(
                title,
                style: Theme.of(
                  context,
                ).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 4),
              Text(subtitle, style: Theme.of(context).textTheme.bodySmall),
            ],
          ),
        ),
      ),
    );
  }
}

import 'dart:async';

import 'package:flutter/material.dart';

import '../app/route_paths.dart';
import '../controllers/cart_controller.dart';
import '../models/cart_item.dart';
import '../models/medicine.dart';
import 'medicine_details/medicine_image.dart';

class OrderDetailCard extends StatelessWidget {
  const OrderDetailCard({super.key});

  @override
  Widget build(BuildContext context) {
    return RoundedCard(
      child: Column(
        children: const [
          SummaryRow(label: 'Order ID', value: 'MSA-48329'),
          SummaryRow(label: 'ETA', value: '35-45 mins'),
          SummaryRow(label: 'Payment', value: 'Card •••• 4091'),
        ],
      ),
    );
  }
}

enum BackdropStyle { mint, sand, ocean, sunrise, slate, citrus, blush, pearl }

class _BackdropSpec {
  const _BackdropSpec({required this.gradient, required this.accents});

  final List<Color> gradient;
  final List<Color> accents;

  static _BackdropSpec forStyle(BackdropStyle style) {
    switch (style) {
      case BackdropStyle.mint:
        return const _BackdropSpec(
          gradient: [Color(0xFFEAF4EF), Color(0xFFF8FCFA)],
          accents: [Color(0xFFB8D8CA), Color(0xFFA2CAB8), Color(0xFFCDE4DA)],
        );
      case BackdropStyle.sand:
        return const _BackdropSpec(
          gradient: [Color(0xFFEFF6F1), Color(0xFFF8FCFA)],
          accents: [Color(0xFFC2DDD1), Color(0xFFAFD1C2), Color(0xFFD5E9DE)],
        );
      case BackdropStyle.ocean:
        return const _BackdropSpec(
          gradient: [Color(0xFFEAF5F1), Color(0xFFF8FCFB)],
          accents: [Color(0xFFB5D4C7), Color(0xFFA2C8B8), Color(0xFFCFE3D9)],
        );
      case BackdropStyle.sunrise:
        return const _BackdropSpec(
          gradient: [Color(0xFFECF5F0), Color(0xFFF7FCF9)],
          accents: [Color(0xFFBDD9CC), Color(0xFFA7CCBC), Color(0xFFD0E5DB)],
        );
      case BackdropStyle.slate:
        return const _BackdropSpec(
          gradient: [Color(0xFFEDF5F1), Color(0xFFF8FCFB)],
          accents: [Color(0xFFBBD6CA), Color(0xFFA9CBBE), Color(0xFFD2E5DC)],
        );
      case BackdropStyle.citrus:
        return const _BackdropSpec(
          gradient: [Color(0xFFEFF7F2), Color(0xFFF9FCFA)],
          accents: [Color(0xFFBFDCCD), Color(0xFFAED2C1), Color(0xFFD4E8DE)],
        );
      case BackdropStyle.blush:
        return const _BackdropSpec(
          gradient: [Color(0xFFEEF7F2), Color(0xFFF9FCFA)],
          accents: [Color(0xFFC4DFD2), Color(0xFFB1D3C4), Color(0xFFD7EAE0)],
        );
      case BackdropStyle.pearl:
        return const _BackdropSpec(
          gradient: [Color(0xFFF1F8F4), Color(0xFFFAFCFB)],
          accents: [Color(0xFFC3DECF), Color(0xFFB1D3C3), Color(0xFFD9EBE1)],
        );
    }
  }

  static _BackdropSpec dark() {
    return const _BackdropSpec(
      gradient: [Color(0xFF0F1915), Color(0xFF15231D)],
      accents: [Color(0xFF294137), Color(0xFF315046), Color(0xFF3A5E52)],
    );
  }
}

class DecorativeBackdrop extends StatefulWidget {
  const DecorativeBackdrop({super.key, this.style = BackdropStyle.mint});

  final BackdropStyle style;

  @override
  State<DecorativeBackdrop> createState() => _DecorativeBackdropState();
}

class _DecorativeBackdropState extends State<DecorativeBackdrop>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 10),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final spec = isDark
        ? _BackdropSpec.dark()
        : _BackdropSpec.forStyle(widget.style);
    return RepaintBoundary(
      child: AnimatedBuilder(
        animation: CurvedAnimation(
          parent: _controller,
          curve: Curves.easeInOut,
        ),
        builder: (context, _) {
          final drift = (_controller.value - 0.5) * 24;
          return IgnorePointer(
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: spec.gradient,
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: Stack(
                children: [
                  Positioned(
                    top: -80 + drift,
                    right: -60 - drift * 0.3,
                    child: _Bubble(
                      color: spec.accents[0].withValues(alpha: 0.72),
                      size: 180,
                    ),
                  ),
                  Positioned(
                    bottom: -100 - drift * 0.8,
                    left: -40 + drift * 0.4,
                    child: _Bubble(
                      color: spec.accents[1].withValues(alpha: 0.72),
                      size: 200,
                    ),
                  ),
                  Positioned(
                    top: 140 - drift * 0.5,
                    left: -20 + drift,
                    child: _Bubble(
                      color: spec.accents[2].withValues(alpha: 0.68),
                      size: 120,
                    ),
                  ),
                  Positioned(
                    top: 280 + drift * 0.25,
                    right: 24,
                    child: _Bubble(
                      color: spec.accents[0].withValues(alpha: 0.44),
                      size: 92,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class _Bubble extends StatelessWidget {
  const _Bubble({required this.color, required this.size});

  final Color color;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: size,
      width: size,
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: color.withValues(alpha: 0.3),
            blurRadius: 26,
            spreadRadius: 2,
          ),
        ],
      ),
    );
  }
}

class SearchBarCard extends StatelessWidget {
  const SearchBarCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 16,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Row(
        children: [
          const Icon(Icons.search),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              'Search medicines, brands, symptoms',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.primary,
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Text('Search', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }
}

class SearchSuggestionCard extends StatelessWidget {
  const SearchSuggestionCard({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final gradient = isDark
        ? const LinearGradient(
            colors: [Color(0xFF1F2937), Color(0xFF111827)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          )
        : const LinearGradient(
            colors: [Color(0xFFFFF3E6), Colors.white],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          );
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: gradient,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 16,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Popular searches',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 10),
          const Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              SearchTag(label: 'Headache'),
              SearchTag(label: 'Allergy relief'),
              SearchTag(label: 'Vitamin C'),
              SearchTag(label: 'Cough syrup'),
              SearchTag(label: 'Pain gel'),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              const Icon(Icons.trending_up, size: 18),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  'Most ordered today: ViroShield immunity sachet',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class SearchTag extends StatelessWidget {
  const SearchTag({super.key, required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: scheme.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isDark
              ? scheme.outline.withValues(alpha: 0.5)
              : const Color(0xFFE0ECE9),
        ),
      ),
      child: Text(
        label,
        style: Theme.of(
          context,
        ).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600),
      ),
    );
  }
}

class FlowStrip extends StatelessWidget {
  const FlowStrip({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 16,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Smart flow', style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 12),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: const [
              FlowStep(label: 'Home', icon: Icons.home),
              FlowStep(label: 'Search', icon: Icons.search),
              FlowStep(label: 'List', icon: Icons.grid_view),
              FlowStep(label: 'Detail', icon: Icons.receipt_long),
              FlowStep(label: 'Cart', icon: Icons.shopping_bag),
              FlowStep(label: 'Checkout', icon: Icons.credit_card),
              FlowStep(label: 'Order', icon: Icons.check_circle),
            ],
          ),
        ],
      ),
    );
  }
}

class ConsultationFlowStrip extends StatelessWidget {
  const ConsultationFlowStrip({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 16,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Doctor consultation flow',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: [
              FlowStep(
                label: 'Home',
                icon: Icons.home,
                onTap: () => Navigator.pushNamed(context, RoutePaths.home),
              ),
              FlowStep(
                label: 'Consult doctor',
                icon: Icons.medical_services,
                onTap: () => Navigator.pushNamed(context, RoutePaths.consult),
              ),
              FlowStep(
                label: 'Doctor list',
                icon: Icons.list_alt,
                onTap: () =>
                    Navigator.pushNamed(context, RoutePaths.doctorList),
              ),
              FlowStep(
                label: 'Doctor profile',
                icon: Icons.person,
                onTap: () =>
                    Navigator.pushNamed(context, RoutePaths.doctorProfile),
              ),
              FlowStep(
                label: 'Start consultation',
                icon: Icons.play_circle,
                onTap: () =>
                    Navigator.pushNamed(context, RoutePaths.consultStart),
              ),
              FlowStep(
                label: 'Chat / video',
                icon: Icons.video_call,
                onTap: () =>
                    Navigator.pushNamed(context, RoutePaths.doctorChat),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class FlowStep extends StatelessWidget {
  const FlowStep({
    super.key,
    required this.label,
    required this.icon,
    this.onTap,
  });

  final String label;
  final IconData icon;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final content = Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: isDark
            ? Theme.of(context).colorScheme.surfaceContainerHighest
            : const Color(0xFFF1F7F5),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 18, color: Theme.of(context).colorScheme.primary),
          const SizedBox(width: 6),
          Text(
            label,
            style: Theme.of(
              context,
            ).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );

    if (onTap == null) {
      return content;
    }

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14),
        child: content,
      ),
    );
  }
}

class HomeHeroCard extends StatelessWidget {
  const HomeHeroCard({
    super.key,
    required this.onSearch,
    required this.onBrowse,
  });

  final VoidCallback onSearch;
  final VoidCallback onBrowse;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF0F766E), Color(0xFF74D7C3)],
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
            'Find the right medicine',
            style: textTheme.displayLarge?.copyWith(
              color: Colors.white,
              fontSize: 30,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Search by symptoms, brand, or dosage and check out in minutes.',
            style: textTheme.bodyLarge?.copyWith(
              color: Colors.white.withValues(alpha: 0.92),
            ),
          ),
          const SizedBox(height: 14),
          const Wrap(
            spacing: 10,
            runSpacing: 10,
            children: [
              HeroPill(label: 'Verified brands'),
              HeroPill(label: 'Dose guidance'),
              HeroPill(label: '24/7 support'),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: FilledButton(
                  onPressed: onSearch,
                  style: FilledButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: const Color(0xFF0F766E),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    textStyle: const TextStyle(fontWeight: FontWeight.w600),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  child: const Text('Start search'),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: OutlinedButton(
                  onPressed: onBrowse,
                  style: OutlinedButton.styleFrom(
                    foregroundColor: Colors.white,
                    side: const BorderSide(color: Colors.white),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    textStyle: const TextStyle(fontWeight: FontWeight.w600),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  child: const Text('Browse list'),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class HeroPill extends StatelessWidget {
  const HeroPill({super.key, required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withValues(alpha: 0.5)),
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

class QuickActionStrip extends StatelessWidget {
  const QuickActionStrip({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: QuickActionCard(
            icon: Icons.notifications_active,
            title: 'Refill',
            subtitle: 'Reminders',
          ),
        ),
        SizedBox(width: 12),
        Expanded(
          child: QuickActionCard(
            icon: Icons.support_agent,
            title: 'Doctor',
            subtitle: 'Chat',
            onTap: () => Navigator.pushNamed(context, RoutePaths.doctorList),
          ),
        ),
        SizedBox(width: 12),
        Expanded(
          child: QuickActionCard(
            icon: Icons.local_shipping,
            title: 'Track',
            subtitle: 'Order',
          ),
        ),
      ],
    );
  }
}

class QuickActionCard extends StatelessWidget {
  const QuickActionCard({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
    this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final content = Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
      decoration: BoxDecoration(
        color: scheme.surface,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 18,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        children: [
          Container(
            height: 40,
            width: 40,
            decoration: BoxDecoration(
              color: isDark
                  ? scheme.surfaceContainerHighest
                  : const Color(0xFFE0ECE9),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: Theme.of(context).colorScheme.primary),
          ),
          const SizedBox(height: 10),
          Text(
            title,
            style: Theme.of(
              context,
            ).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w700),
          ),
          Text(
            subtitle,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: scheme.onSurface.withValues(alpha: 0.7),
            ),
          ),
        ],
      ),
    );

    if (onTap == null) {
      return content;
    }

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(18),
        child: content,
      ),
    );
  }
}

class MedicineTile extends StatelessWidget {
  const MedicineTile({
    super.key,
    required this.medicine,
    required this.onTap,
    this.compact = false,
  });

  final Medicine medicine;
  final VoidCallback onTap;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final surface = Theme.of(context).colorScheme.surface;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              medicine.color.withValues(alpha: 0.6),
              isDark ? surface : Colors.white,
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.08),
              blurRadius: 14,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Align(
              alignment: Alignment.topRight,
              child: InfoChip(label: medicine.tag),
            ),
            const Spacer(),
            Hero(
              tag: 'medicine-${medicine.id}',
              child: Container(
                height: compact ? 42 : 58,
                width: compact ? 42 : 58,
                decoration: BoxDecoration(
                  color: isDark ? surface : Colors.white,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.08),
                      blurRadius: 14,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: MedicineImage(
                  medicine: medicine,
                  size: compact ? 42 : 58,
                ),
              ),
            ),
            SizedBox(height: compact ? 8 : 14),
            Text(
              medicine.name,
              style: compact
                  ? Theme.of(context).textTheme.titleSmall
                  : Theme.of(context).textTheme.titleLarge,
              maxLines: compact ? 1 : 2,
              overflow: TextOverflow.ellipsis,
            ),
            SizedBox(height: compact ? 4 : 6),
            Text(
              medicine.strength,
              style: compact
                  ? Theme.of(context).textTheme.bodySmall
                  : Theme.of(context).textTheme.bodyMedium,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            SizedBox(height: compact ? 6 : 10),
            Container(
              padding: EdgeInsets.symmetric(
                horizontal: 10,
                vertical: compact ? 5 : 8,
              ),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.surface,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: Theme.of(context).colorScheme.outlineVariant,
                ),
              ),
              child: Row(
                children: [
                  Text(
                    formatPrice(medicine.price),
                    style: compact
                        ? Theme.of(context).textTheme.titleSmall
                        : Theme.of(context).textTheme.titleLarge,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class MedicineRowTile extends StatelessWidget {
  const MedicineRowTile({
    super.key,
    required this.medicine,
    required this.onTap,
  });

  final Medicine medicine;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(18),
        child: Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.surface,
            borderRadius: BorderRadius.circular(18),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.06),
                blurRadius: 18,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: Row(
            children: [
              Hero(
                tag: 'medicine-${medicine.id}',
                child: Container(
                  height: 52,
                  width: 52,
                  decoration: BoxDecoration(
                    color: medicine.color.withValues(alpha: 0.6),
                    shape: BoxShape.circle,
                  ),
                  child: MedicineImage(medicine: medicine, size: 52),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      medicine.name,
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${medicine.brand} • ${medicine.strength}',
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    formatPrice(medicine.price),
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 6),
                  RatingBadge(
                    rating: medicine.rating,
                    reviews: medicine.reviews,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class MedicineSummaryCard extends StatelessWidget {
  const MedicineSummaryCard({super.key, required this.medicine});

  final Medicine medicine;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.08),
            blurRadius: 18,
            offset: const Offset(0, 12),
          ),
        ],
      ),
      child: Row(
        children: [
          Hero(
            tag: 'medicine-${medicine.id}',
            child: Container(
              height: 60,
              width: 60,
              decoration: BoxDecoration(
                color: medicine.color.withValues(alpha: 0.6),
                shape: BoxShape.circle,
              ),
              child: MedicineImage(medicine: medicine, size: 60),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  medicine.name,
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 4),
                Text(
                  '${medicine.brand} • ${medicine.pack}',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ],
            ),
          ),
          Text(
            formatPrice(medicine.price),
            style: Theme.of(context).textTheme.titleLarge,
          ),
        ],
      ),
    );
  }
}

class CartItemTile extends StatelessWidget {
  const CartItemTile({
    super.key,
    required this.item,
    required this.onChanged,
    required this.onRemove,
    this.onSaveForLater,
  });

  final CartItem item;
  final ValueChanged<int> onChanged;
  final VoidCallback onRemove;
  final VoidCallback? onSaveForLater;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: colors.outlineVariant.withValues(alpha: 0.7)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.035),
            blurRadius: 18,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            height: 64,
            width: 64,
            decoration: BoxDecoration(
              color: item.medicine.color.withValues(alpha: 0.34),
              borderRadius: BorderRadius.circular(18),
            ),
            child: MedicineImage(medicine: item.medicine, size: 64),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.medicine.name,
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  '${item.medicine.brand} • ${item.medicine.pack}',
                  style: theme.textTheme.bodySmall,
                ),
                const SizedBox(height: 8),
                QuantityStepper(
                  quantity: item.quantity,
                  onAdd: () => onChanged(item.quantity + 1),
                  onRemove: () => onChanged(item.quantity - 1),
                  compact: true,
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                formatPrice(item.totalPrice),
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                '${formatPrice(item.medicine.price)} each',
                style: theme.textTheme.bodySmall,
              ),
              const SizedBox(height: 8),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (onSaveForLater != null)
                    IconButton(
                      constraints: const BoxConstraints.tightFor(
                        width: 36,
                        height: 36,
                      ),
                      padding: EdgeInsets.zero,
                      icon: const Icon(Icons.bookmark_border_rounded),
                      tooltip: 'Save for later',
                      onPressed: onSaveForLater,
                    ),
                  IconButton(
                    constraints: const BoxConstraints.tightFor(
                      width: 36,
                      height: 36,
                    ),
                    padding: EdgeInsets.zero,
                    icon: const Icon(Icons.delete_outline),
                    tooltip: 'Remove item',
                    onPressed: onRemove,
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class DeliveryProgressCard extends StatelessWidget {
  const DeliveryProgressCard({
    super.key,
    required this.subtotal,
    required this.itemCount,
    required this.threshold,
  });

  final double subtotal;
  final int itemCount;
  final double threshold;

  @override
  Widget build(BuildContext context) {
    final progress = (subtotal / threshold).clamp(0.0, 1.0);
    final remaining = (threshold - subtotal).clamp(0.0, threshold);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final trackColor = isDark
        ? Theme.of(context).colorScheme.surfaceContainerHighest
        : const Color(0xFFE0ECE9);
    return RoundedCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Cart summary',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              Text(
                '$itemCount items',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ],
          ),
          const SizedBox(height: 12),
          SummaryRow(label: 'Subtotal', value: formatPrice(subtotal)),
          const SizedBox(height: 8),
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: LinearProgressIndicator(
              value: progress,
              minHeight: 8,
              backgroundColor: trackColor,
              valueColor: AlwaysStoppedAnimation<Color>(
                Theme.of(context).colorScheme.primary,
              ),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            remaining > 0
                ? 'Add ${formatPrice(remaining)} for free delivery.'
                : 'Free delivery unlocked.',
            style: Theme.of(context).textTheme.bodyMedium,
          ),
        ],
      ),
    );
  }
}

class QuantityStepper extends StatelessWidget {
  const QuantityStepper({
    super.key,
    required this.quantity,
    required this.onAdd,
    required this.onRemove,
    this.compact = false,
  });

  final int quantity;
  final VoidCallback onAdd;
  final VoidCallback onRemove;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: compact ? 6 : 12,
        vertical: compact ? 3 : 8,
      ),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconButton(
            iconSize: compact ? 18 : 20,
            constraints: BoxConstraints.tightFor(
              width: compact ? 30 : 40,
              height: compact ? 30 : 40,
            ),
            padding: EdgeInsets.zero,
            onPressed: onRemove,
            icon: const Icon(Icons.remove),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Text(
              '$quantity',
              style: Theme.of(context).textTheme.titleLarge,
            ),
          ),
          IconButton(
            iconSize: compact ? 18 : 20,
            constraints: BoxConstraints.tightFor(
              width: compact ? 30 : 40,
              height: compact ? 30 : 40,
            ),
            padding: EdgeInsets.zero,
            onPressed: onAdd,
            icon: const Icon(Icons.add),
          ),
        ],
      ),
    );
  }
}

class RatingBadge extends StatelessWidget {
  const RatingBadge({super.key, required this.rating, required this.reviews});

  final double rating;
  final int reviews;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          const Icon(Icons.star, color: Color(0xFFFFC857), size: 16),
          const SizedBox(width: 4),
          Text(
            '$rating ($reviews)',
            style: Theme.of(context).textTheme.bodyMedium,
          ),
        ],
      ),
    );
  }
}

class InfoChip extends StatelessWidget {
  const InfoChip({super.key, required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Text(
        label,
        style: Theme.of(
          context,
        ).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600),
      ),
    );
  }
}

class InfoPill extends StatelessWidget {
  const InfoPill({super.key, required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label,
        style: Theme.of(
          context,
        ).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600),
      ),
    );
  }
}

class BulletLine extends StatelessWidget {
  const BulletLine({super.key, required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 6),
            child: Icon(
              Icons.circle,
              size: 6,
              color: Theme.of(context).colorScheme.primary,
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(text, style: Theme.of(context).textTheme.bodyMedium),
          ),
        ],
      ),
    );
  }
}

class InfoBanner extends StatelessWidget {
  const InfoBanner({
    super.key,
    required this.title,
    required this.subtitle,
    required this.actionLabel,
    required this.onPressed,
  });

  final String title;
  final String subtitle;
  final String actionLabel;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF0F766E), Color(0xFF7ED7C1)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: Theme.of(
                    context,
                  ).textTheme.titleLarge?.copyWith(color: Colors.white),
                ),
                const SizedBox(height: 6),
                Text(
                  subtitle,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: Colors.white.withValues(alpha: 0.9),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          SecondaryButton(
            label: actionLabel,
            onPressed: onPressed,
            inverted: true,
          ),
        ],
      ),
    );
  }
}

class MiniStepRow extends StatelessWidget {
  const MiniStepRow({
    super.key,
    required this.steps,
    required this.activeIndex,
  });

  final List<String> steps;
  final int activeIndex;

  @override
  Widget build(BuildContext context) {
    final activeColor = Theme.of(context).colorScheme.primary;
    const inactiveColor = Color(0xFFCED7DF);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: List.generate(steps.length, (index) {
            final isActive = index <= activeIndex;
            final isCompleted = index < activeIndex;
            return Expanded(
              child: Row(
                children: [
                  Container(
                    height: 12,
                    width: 12,
                    decoration: BoxDecoration(
                      color: isActive ? activeColor : inactiveColor,
                      shape: BoxShape.circle,
                    ),
                  ),
                  if (index != steps.length - 1)
                    Expanded(
                      child: Container(
                        height: 2,
                        margin: const EdgeInsets.symmetric(horizontal: 6),
                        color: isCompleted ? activeColor : inactiveColor,
                      ),
                    ),
                ],
              ),
            );
          }),
        ),
        const SizedBox(height: 8),
        Row(
          children: steps
              .map(
                (label) => Expanded(
                  child: Text(
                    label,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              )
              .toList(),
        ),
      ],
    );
  }
}

class ActionTile extends StatelessWidget {
  const ActionTile({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
    this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final content = Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: scheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: Theme.of(context).colorScheme.primary),
          const SizedBox(height: 10),
          Text(
            title,
            style: Theme.of(
              context,
            ).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 4),
          Text(
            subtitle,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: scheme.onSurface.withValues(alpha: 0.7),
            ),
          ),
        ],
      ),
    );

    if (onTap == null) {
      return content;
    }

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: content,
      ),
    );
  }
}

class StepHeader extends StatelessWidget {
  const StepHeader({
    super.key,
    required this.title,
    required this.subtitle,
    this.trailing,
    this.onTrailingTap,
  });

  final String title;
  final String subtitle;
  final String? trailing;
  final VoidCallback? onTrailingTap;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 4),
            Text(subtitle, style: Theme.of(context).textTheme.bodyMedium),
          ],
        ),
        if (trailing != null)
          TextButton(onPressed: onTrailingTap, child: Text(trailing!)),
      ],
    );
  }
}

class CheckoutProgress extends StatelessWidget {
  const CheckoutProgress({super.key, required this.activeIndex});

  final int activeIndex;

  @override
  Widget build(BuildContext context) {
    final steps = [
      _CheckoutStepData(icon: Icons.location_on, label: 'Address'),
      _CheckoutStepData(icon: Icons.schedule, label: 'Slot'),
      _CheckoutStepData(icon: Icons.credit_card, label: 'Payment'),
    ];
    final scheme = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final activeColor = scheme.primary;
    return Row(
      children: List.generate(steps.length, (index) {
        final step = steps[index];
        final isActive = index <= activeIndex;
        return Expanded(
          child: Container(
            margin: const EdgeInsets.symmetric(horizontal: 4),
            padding: const EdgeInsets.symmetric(vertical: 10),
            decoration: BoxDecoration(
              color: isActive
                  ? activeColor.withValues(alpha: 0.15)
                  : scheme.surface,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: isActive
                    ? activeColor
                    : scheme.outline.withValues(alpha: isDark ? 0.6 : 0.3),
              ),
            ),
            child: Column(
              children: [
                Icon(
                  step.icon,
                  size: 18,
                  color: isActive
                      ? activeColor
                      : scheme.onSurface.withValues(alpha: 0.6),
                ),
                const SizedBox(height: 4),
                Text(
                  step.label,
                  style: Theme.of(
                    context,
                  ).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600),
                ),
              ],
            ),
          ),
        );
      }),
    );
  }
}

class _CheckoutStepData {
  const _CheckoutStepData({required this.icon, required this.label});

  final IconData icon;
  final String label;
}

class RoundedCard extends StatelessWidget {
  const RoundedCard({super.key, required this.child, this.borderColor});

  final Widget child;
  final Color? borderColor;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: scheme.surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color:
              borderColor ??
              (isDark
                  ? scheme.outline.withValues(alpha: 0.28)
                  : const Color(0xFFE1EBE9)),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: isDark ? 0.18 : 0.055),
            blurRadius: 16,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: child,
    );
  }
}

class SummaryRow extends StatelessWidget {
  const SummaryRow({
    super.key,
    required this.label,
    required this.value,
    this.isTotal = false,
  });

  final String label;
  final String value;
  final bool isTotal;

  @override
  Widget build(BuildContext context) {
    final style = isTotal
        ? Theme.of(context).textTheme.titleLarge
        : Theme.of(context).textTheme.bodyMedium;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Expanded(
            child: Text(
              label,
              style: style,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          const SizedBox(width: 10),
          Flexible(
            child: Text(
              value,
              style: style,
              textAlign: TextAlign.right,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}

class PriceSummaryCard extends StatelessWidget {
  const PriceSummaryCard({
    super.key,
    required this.subtotal,
    this.discount = 0,
    required this.delivery,
    required this.tax,
    required this.total,
  });

  final double subtotal;
  final double discount;
  final double delivery;
  final double tax;
  final double total;

  @override
  Widget build(BuildContext context) {
    return RoundedCard(
      child: Column(
        children: [
          SummaryRow(label: 'Subtotal', value: formatPrice(subtotal)),
          if (discount > 0)
            SummaryRow(
              label: 'Coupon discount',
              value: '-${formatPrice(discount)}',
            ),
          SummaryRow(
            label: 'Delivery',
            value: delivery == 0 ? 'Free' : formatPrice(delivery),
          ),
          SummaryRow(label: 'Tax', value: formatPrice(tax)),
          const Divider(height: 24),
          SummaryRow(label: 'Total', value: formatPrice(total), isTotal: true),
        ],
      ),
    );
  }
}

class EmptyCartState extends StatelessWidget {
  const EmptyCartState({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.shopping_bag_outlined,
              size: 64,
              color: Theme.of(context).colorScheme.primary,
            ),
            const SizedBox(height: 16),
            Text(
              'Your cart is empty',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 8),
            Text(
              'Browse medicines and add them to the cart for checkout.',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 20),
            PrimaryButton(
              label: 'Browse medicines',
              onPressed: () => Navigator.pushNamed(context, RoutePaths.list),
            ),
          ],
        ),
      ),
    );
  }
}

class CartIconButton extends StatelessWidget {
  const CartIconButton({super.key, required this.onPressed});

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final cart = CartScope.of(context);
    return AnimatedBuilder(
      animation: cart,
      builder: (context, child) {
        final count = cart.itemCount;
        return Stack(
          clipBehavior: Clip.none,
          children: [
            IconButton(
              icon: const Icon(Icons.shopping_bag_outlined),
              onPressed: onPressed,
            ),
            Positioned(
              right: 6,
              top: 6,
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 220),
                transitionBuilder: (child, animation) => ScaleTransition(
                  scale: animation,
                  child: FadeTransition(opacity: animation, child: child),
                ),
                child: count > 0
                    ? Container(
                        key: ValueKey(count),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 6,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: Theme.of(context).colorScheme.primary,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          '$count',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                          ),
                        ),
                      )
                    : const SizedBox.shrink(key: ValueKey('empty')),
              ),
            ),
          ],
        );
      },
    );
  }
}

class PrimaryButton extends StatelessWidget {
  const PrimaryButton({
    super.key,
    required this.label,
    required this.onPressed,
  });

  final String label;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return FilledButton(onPressed: onPressed, child: Text(label));
  }
}

class SecondaryButton extends StatelessWidget {
  const SecondaryButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.inverted = false,
  });

  final String label;
  final VoidCallback onPressed;
  final bool inverted;

  @override
  Widget build(BuildContext context) {
    final style = OutlinedButton.styleFrom(
      side: BorderSide(
        color: inverted ? Colors.white : Theme.of(context).colorScheme.primary,
      ),
      foregroundColor: inverted
          ? Colors.white
          : Theme.of(context).colorScheme.primary,
    );
    return OutlinedButton(
      onPressed: onPressed,
      style: style,
      child: Text(label),
    );
  }
}

class StaggeredReveal extends StatefulWidget {
  const StaggeredReveal({
    super.key,
    required this.index,
    required this.child,
    this.enabled = true,
  });

  final int index;
  final Widget child;
  final bool enabled;

  @override
  State<StaggeredReveal> createState() => _StaggeredRevealState();
}

class _StaggeredRevealState extends State<StaggeredReveal>
    with SingleTickerProviderStateMixin {
  static const int _maxAnimatedIndex = 8;

  AnimationController? _controller;
  Timer? _startTimer;
  late final Animation<double> _fade;
  late final Animation<Offset> _slide;

  bool get _shouldAnimate =>
      widget.enabled && widget.index <= _maxAnimatedIndex;

  @override
  void initState() {
    super.initState();
    if (_shouldAnimate) {
      _controller = AnimationController(
        vsync: this,
        duration: const Duration(milliseconds: 380),
      );
      _fade = CurvedAnimation(parent: _controller!, curve: Curves.easeOutCubic);
      _slide = Tween<Offset>(
        begin: const Offset(0, 0.08),
        end: Offset.zero,
      ).animate(_fade);
      _startTimer = Timer(Duration(milliseconds: 60 * widget.index), () {
        if (mounted) {
          _controller?.forward();
        }
      });
    } else {
      _fade = const AlwaysStoppedAnimation(1);
      _slide = const AlwaysStoppedAnimation(Offset.zero);
    }
  }

  @override
  void dispose() {
    _startTimer?.cancel();
    _controller?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!_shouldAnimate) return widget.child;
    return FadeTransition(
      opacity: _fade,
      child: SlideTransition(position: _slide, child: widget.child),
    );
  }
}

class ScrollTopHide extends StatefulWidget {
  const ScrollTopHide({
    super.key,
    required this.child,
    this.height = 42,
    this.overlayColor,
  });

  final Widget child;
  final double height;
  final Color? overlayColor;

  @override
  State<ScrollTopHide> createState() => _ScrollTopHideState();
}

class _ScrollTopHideState extends State<ScrollTopHide> {
  double _opacity = 0;

  bool _onScroll(ScrollNotification notification) {
    if (notification.metrics.axis != Axis.vertical) return false;
    final next = (notification.metrics.pixels / 36).clamp(0.0, 1.0);
    if ((next - _opacity).abs() < 0.02) return false;
    setState(() => _opacity = next);
    return false;
  }

  @override
  Widget build(BuildContext context) {
    final color =
        widget.overlayColor ?? Theme.of(context).scaffoldBackgroundColor;
    return NotificationListener<ScrollNotification>(
      onNotification: _onScroll,
      child: Stack(
        children: [
          widget.child,
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: IgnorePointer(
              child: AnimatedOpacity(
                opacity: _opacity,
                duration: const Duration(milliseconds: 140),
                curve: Curves.easeOutCubic,
                child: Container(
                  height: widget.height,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [color, color.withValues(alpha: 0)],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

String formatPrice(double value) => '₹${value.toStringAsFixed(2)}';

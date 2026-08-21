import 'package:flutter/material.dart';

import '../app/route_paths.dart';
import '../controllers/cart_controller.dart';
import '../models/medicine.dart';
import '../widgets/common_widgets.dart';
import '../widgets/medicine_details/medicine_detail_components.dart';
import '../widgets/medicine_details/medicine_image.dart';

/// One reusable medicine-details UI for every [Medicine] in the catalogue.
class MedicineDetailsPage extends StatelessWidget {
  const MedicineDetailsPage({super.key, required this.medicine});

  final Medicine medicine;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final features = medicineFeatures(medicine);
    final highlights = medicineHighlights(medicine);

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      bottomNavigationBar: MedicinePurchaseBar(medicine: medicine),
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            automaticallyImplyLeading: false,
            pinned: false,
            expandedHeight: 330,
            backgroundColor: isDark ? colors.surface : colors.surfaceContainer,
            surfaceTintColor: Colors.transparent,
            flexibleSpace: FlexibleSpaceBar(
              collapseMode: CollapseMode.pin,
              background: MedicineHero(medicine: medicine),
            ),
          ),
          SliverToBoxAdapter(
            child: Transform.translate(
              offset: const Offset(0, -22),
              child: Container(
                padding: const EdgeInsets.fromLTRB(20, 24, 20, 18),
                decoration: BoxDecoration(
                  color: Theme.of(context).scaffoldBackgroundColor,
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(28),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      medicine.name,
                      style: Theme.of(context).textTheme.headlineMedium
                          ?.copyWith(
                            fontWeight: FontWeight.w800,
                            letterSpacing: -.35,
                          ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      '${medicine.category} · ${medicine.brand}',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: colors.onSurfaceVariant,
                      ),
                    ),
                    const SizedBox(height: 15),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        MedicineRating(
                          rating: medicine.rating,
                          reviews: medicine.reviews,
                        ),
                        MedicineBenefitTag(label: medicine.tag),
                      ],
                    ),
                    const SizedBox(height: 20),
                    Text(
                      medicine.description,
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        color: colors.onSurfaceVariant,
                        height: 1.48,
                      ),
                    ),
                    const SizedBox(height: 24),
                    MedicineFeatureGrid(features: features),
                    const SizedBox(height: 28),
                    MedicineHighlights(highlights: highlights),
                    const SizedBox(height: 18),
                    _DirectionsSection(directions: medicine.directions),
                    const SizedBox(height: 102),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Backward-compatible route target. It delegates to [MedicineDetailsPage].
class MedicineDetailScreen extends MedicineDetailsPage {
  const MedicineDetailScreen({super.key, required super.medicine});
}

class MedicineHero extends StatelessWidget {
  const MedicineHero({super.key, required this.medicine});
  final Medicine medicine;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Stack(
      fit: StackFit.expand,
      children: [
        DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: isDark
                  ? [colors.surface, colors.surfaceContainer]
                  : [
                      medicine.color.withValues(alpha: .22),
                      colors.surfaceContainer,
                    ],
            ),
          ),
        ),
        Positioned(
          top: 76,
          left: 10,
          right: 10,
          child: _MedicineGallery(medicine: medicine),
        ),
        SafeArea(
          bottom: false,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
            child: Align(
              alignment: Alignment.topRight,
              child: _HeroButton(
                tooltip: 'Share medicine',
                icon: Icons.ios_share_rounded,
                onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Medicine details ready to share.'),
                  ),
                ),
              ),
            ),
          ),
        ),
        Positioned(
          bottom: 28,
          left: 0,
          right: 0,
          child: Center(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: BoxDecoration(
                color: colors.surface.withValues(alpha: .86),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: colors.outlineVariant.withValues(alpha: .75),
                ),
              ),
              child: Text(
                medicine.tag,
                style: Theme.of(context).textTheme.labelMedium?.copyWith(
                  color: colors.onSurface,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _MedicineGallery extends StatelessWidget {
  const _MedicineGallery({required this.medicine});
  final Medicine medicine;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      height: 218,
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: isDark ? colors.surfaceContainerHigh : colors.surface,
        borderRadius: BorderRadius.circular(28),
        border: Border.all(
          color: isDark
              ? colors.outlineVariant.withValues(alpha: .85)
              : Colors.white.withValues(alpha: .8),
        ),
        boxShadow: [
          BoxShadow(
            color: medicine.color.withValues(alpha: isDark ? .16 : .20),
            blurRadius: 32,
            offset: const Offset(0, 16),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: medicine.color.withValues(alpha: isDark ? .13 : .10),
          ),
          child: Center(
            child: MedicineImage(medicine: medicine, size: 196, hero: true),
          ),
        ),
      ),
    );
  }
}

class _HeroButton extends StatelessWidget {
  const _HeroButton({
    required this.tooltip,
    required this.icon,
    required this.onPressed,
  });
  final String tooltip;
  final IconData icon;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Material(
      color: colors.surface.withValues(alpha: .88),
      shape: const CircleBorder(),
      child: IconButton(
        tooltip: tooltip,
        onPressed: onPressed,
        constraints: const BoxConstraints.tightFor(width: 40, height: 40),
        padding: EdgeInsets.zero,
        icon: Icon(icon, size: 17),
      ),
    );
  }
}

class _DirectionsSection extends StatelessWidget {
  const _DirectionsSection({required this.directions});
  final List<String> directions;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: colors.surfaceContainer,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: colors.outlineVariant.withValues(alpha: .75)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Directions & care',
            style: Theme.of(
              context,
            ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 9),
          ...directions.map(
            (direction) => Padding(
              padding: const EdgeInsets.only(bottom: 7),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    Icons.check_circle_rounded,
                    color: colors.primary,
                    size: 18,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      direction,
                      style: Theme.of(context).textTheme.bodyMedium,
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

class MedicinePurchaseBar extends StatelessWidget {
  const MedicinePurchaseBar({super.key, required this.medicine});
  final Medicine medicine;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final cart = CartScope.of(context);
    return SafeArea(
      top: false,
      child: Container(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 14),
        decoration: BoxDecoration(
          color: colors.surface,
          border: Border(top: BorderSide(color: colors.outlineVariant)),
          boxShadow: [
            BoxShadow(
              color: colors.shadow.withValues(alpha: .08),
              blurRadius: 18,
              offset: const Offset(0, -6),
            ),
          ],
        ),
        child: Row(
          children: [
            Expanded(
              flex: 4,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text('Price', style: Theme.of(context).textTheme.bodySmall),
                  Text(
                    formatPrice(medicine.price),
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  Text(
                    'Inclusive of all taxes',
                    style: Theme.of(context).textTheme.labelSmall,
                  ),
                ],
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              flex: 4,
              child: OutlinedButton(
                onPressed: () => Navigator.pushNamed(
                  context,
                  RoutePaths.added,
                  arguments: medicine,
                ),
                style: OutlinedButton.styleFrom(
                  minimumSize: const Size.fromHeight(48),
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                ),
                child: const Text('Buy now'),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              flex: 5,
              child: FilledButton(
                onPressed: () {
                  cart.add(medicine);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('${medicine.name} added to cart')),
                  );
                },
                style: FilledButton.styleFrom(
                  minimumSize: const Size.fromHeight(48),
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                ),
                child: const Text(
                  'Add to cart',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

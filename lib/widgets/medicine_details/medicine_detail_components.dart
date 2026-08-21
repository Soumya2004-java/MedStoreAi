import 'package:flutter/material.dart';

import '../../models/medicine.dart';

class MedicineFeature {
  const MedicineFeature({
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  final IconData icon;
  final String title;
  final String subtitle;
}

class MedicineHighlight {
  const MedicineHighlight({
    required this.icon,
    required this.title,
    required this.description,
  });

  final IconData icon;
  final String title;
  final String description;
}

List<MedicineFeature> medicineFeatures(Medicine medicine) => [
  MedicineFeature(
    icon: _formIcon(medicine.form),
    title: medicine.form,
    subtitle: medicine.strength,
  ),
  MedicineFeature(
    icon: Icons.inventory_2_outlined,
    title: 'Pack',
    subtitle: medicine.pack,
  ),
  MedicineFeature(
    icon: Icons.health_and_safety_outlined,
    title: 'Support',
    subtitle: medicine.category,
  ),
  MedicineFeature(
    icon: Icons.verified_user_outlined,
    title: 'Quality',
    subtitle: 'Verified',
  ),
];

List<MedicineHighlight> medicineHighlights(Medicine medicine) => medicine
    .highlights
    .map(
      (highlight) => MedicineHighlight(
        icon: _highlightIcon(medicine.category),
        title: highlight,
        description: medicine.description,
      ),
    )
    .toList(growable: false);

class MedicineRating extends StatelessWidget {
  const MedicineRating({
    super.key,
    required this.rating,
    required this.reviews,
  });

  final double rating;
  final int reviews;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
      decoration: BoxDecoration(
        color: colors.primaryContainer,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.star_rounded, size: 17, color: colors.primary),
          const SizedBox(width: 4),
          Text(
            rating.toStringAsFixed(1),
            style: TextStyle(
              color: colors.onPrimaryContainer,
              fontWeight: FontWeight.w800,
            ),
          ),
          Text(
            '  ($reviews reviews)',
            style: TextStyle(color: colors.onPrimaryContainer, fontSize: 12),
          ),
        ],
      ),
    );
  }
}

class MedicineBenefitTag extends StatelessWidget {
  const MedicineBenefitTag({super.key, required this.label});
  final String label;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
      decoration: BoxDecoration(
        border: Border.all(color: colors.outlineVariant),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: colors.onSurfaceVariant,
          fontWeight: FontWeight.w700,
          fontSize: 12,
        ),
      ),
    );
  }
}

class MedicineFeatureGrid extends StatelessWidget {
  const MedicineFeatureGrid({super.key, required this.features});
  final List<MedicineFeature> features;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, constraints) {
      final columns = constraints.maxWidth >= 600 ? 4 : 2;
      return GridView.count(
        crossAxisCount: columns,
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        mainAxisSpacing: 10,
        crossAxisSpacing: 10,
        childAspectRatio: columns == 4 ? 1.1 : 1.55,
        children: features
            .map((feature) => MedicineFeatureCard(feature: feature))
            .toList(growable: false),
      );
    },
  );
}

class MedicineFeatureCard extends StatelessWidget {
  const MedicineFeatureCard({super.key, required this.feature});
  final MedicineFeature feature;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: colors.surfaceContainer,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: colors.outlineVariant.withValues(alpha: .7)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(feature.icon, size: 20, color: colors.primary),
          const SizedBox(height: 7),
          Text(
            feature.title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: Theme.of(
              context,
            ).textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 2),
          Text(
            feature.subtitle,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: Theme.of(context).textTheme.bodySmall,
          ),
        ],
      ),
    );
  }
}

class MedicineHighlights extends StatelessWidget {
  const MedicineHighlights({super.key, required this.highlights});
  final List<MedicineHighlight> highlights;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text('Highlights', style: Theme.of(context).textTheme.titleLarge),
      const SizedBox(height: 7),
      Container(
        width: 42,
        height: 3,
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.primary,
          borderRadius: BorderRadius.circular(4),
        ),
      ),
      const SizedBox(height: 12),
      ...highlights.map(
        (highlight) => Padding(
          padding: const EdgeInsets.only(bottom: 10),
          child: HighlightCard(highlight: highlight),
        ),
      ),
    ],
  );
}

class HighlightCard extends StatelessWidget {
  const HighlightCard({super.key, required this.highlight, this.onTap});
  final MedicineHighlight highlight;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Material(
      color: colors.surface,
      borderRadius: BorderRadius.circular(18),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(18),
        child: Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: colors.outlineVariant),
          ),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(9),
                decoration: BoxDecoration(
                  color: colors.primaryContainer,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(highlight.icon, color: colors.primary, size: 19),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      highlight.title,
                      style: Theme.of(context).textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      highlight.description,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ],
                ),
              ),
              Icon(Icons.chevron_right_rounded, color: colors.onSurfaceVariant),
            ],
          ),
        ),
      ),
    );
  }
}

IconData _formIcon(String form) {
  final value = form.toLowerCase();
  if (value.contains('spray')) {
    return Icons.air;
  }
  if (value.contains('gel') ||
      value.contains('cream') ||
      value.contains('lotion')) {
    return Icons.water_drop_outlined;
  }
  if (value.contains('powder') || value.contains('sachet')) {
    return Icons.grain_outlined;
  }
  if (value.contains('solution') || value.contains('syrup')) {
    return Icons.local_drink_outlined;
  }
  return Icons.medication_outlined;
}

IconData _highlightIcon(String category) {
  final value = category.toLowerCase();
  if (value.contains('skin') || value.contains('first aid')) {
    return Icons.healing_outlined;
  }
  if (value.contains('pain')) {
    return Icons.accessibility_new_outlined;
  }
  if (value.contains('allergy') || value.contains('nasal')) {
    return Icons.air;
  }
  if (value.contains('digestion') || value.contains('constipation')) {
    return Icons.spa_outlined;
  }
  return Icons.health_and_safety_outlined;
}

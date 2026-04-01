import 'package:flutter/material.dart';

import '../app/route_paths.dart';
import '../controllers/cart_controller.dart';
import '../models/medicine.dart';
import '../widgets/common_widgets.dart';

class MedicineDetailScreen extends StatelessWidget {
  const MedicineDetailScreen({super.key, required this.medicine});

  final Medicine medicine;

  @override
  Widget build(BuildContext context) {
    final cart = CartScope.of(context);
    final scheme = Theme.of(context).colorScheme;
    return Scaffold(
      bottomNavigationBar: SafeArea(
        top: false,
        child: Container(
          margin: const EdgeInsets.fromLTRB(14, 8, 14, 14),
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: scheme.surface,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: scheme.outlineVariant),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.08),
                blurRadius: 16,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: Row(
            children: [
              Expanded(
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 10,
                  ),
                  decoration: BoxDecoration(
                    color: scheme.surfaceContainerHighest,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'Price',
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                      Text(
                        formatPrice(medicine.price),
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: OutlinedButton(
                  onPressed: () => Navigator.pushNamed(
                    context,
                    RoutePaths.added,
                    arguments: medicine,
                  ),
                  child: const Text('Buy now'),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: FilledButton(
                  onPressed: () {
                    cart.add(medicine);
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('${medicine.name} added to cart')),
                    );
                  },
                  style: FilledButton.styleFrom(
                    minimumSize: const Size.fromHeight(44),
                    alignment: Alignment.center,
                    textStyle: const TextStyle(
                      fontWeight: FontWeight.w700,
                      height: 1.1,
                    ),
                  ),
                  child: const Text(
                    'Add to cart',
                    textAlign: TextAlign.center,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      body: Stack(
        children: [
          const DecorativeBackdrop(style: BackdropStyle.sunrise),
          CustomScrollView(
            slivers: [
              SliverAppBar(
                pinned: true,
                expandedHeight: 240,
                flexibleSpace: FlexibleSpaceBar(
                  centerTitle: true,
                  collapseMode: CollapseMode.pin,
                  background: Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          medicine.color,
                          Theme.of(context).brightness == Brightness.dark
                              ? Theme.of(context).colorScheme.surface
                              : Colors.white,
                        ],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                    ),
                    child: Center(
                      child: Padding(
                        padding: const EdgeInsets.only(bottom: 26),
                        child: Hero(
                          tag: 'medicine-${medicine.id}',
                          child: Container(
                            height: 88,
                            width: 88,
                            decoration: BoxDecoration(
                              color:
                                  Theme.of(context).brightness ==
                                      Brightness.dark
                                  ? Theme.of(context).colorScheme.surface
                                  : Colors.white,
                              shape: BoxShape.circle,
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withValues(alpha: 0.08),
                                  blurRadius: 20,
                                  offset: const Offset(0, 12),
                                ),
                              ],
                            ),
                            child: Icon(
                              Icons.medication,
                              size: 42,
                              color: Theme.of(context).colorScheme.primary,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  title: Text(medicine.name),
                  titlePadding: const EdgeInsets.only(bottom: 12),
                ),
                actions: [
                  CartIconButton(
                    onPressed: () =>
                        Navigator.pushNamed(context, RoutePaths.cart),
                  ),
                  const SizedBox(width: 12),
                ],
              ),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        medicine.brand,
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          RatingBadge(
                            rating: medicine.rating,
                            reviews: medicine.reviews,
                          ),
                          const SizedBox(width: 12),
                          InfoChip(label: medicine.tag),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Text(
                        medicine.description,
                        style: Theme.of(context).textTheme.bodyLarge,
                      ),
                      const SizedBox(height: 20),
                      Wrap(
                        spacing: 10,
                        runSpacing: 10,
                        children: [
                          InfoPill(label: medicine.strength),
                          InfoPill(label: medicine.form),
                          InfoPill(label: medicine.pack),
                          InfoPill(label: medicine.category),
                        ],
                      ),
                      const SizedBox(height: 22),
                      Text(
                        'Highlights',
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                      const SizedBox(height: 12),
                      ...medicine.highlights.map(
                        (item) => BulletLine(text: item),
                      ),
                      const SizedBox(height: 18),
                      Text(
                        'Directions',
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                      const SizedBox(height: 12),
                      ...medicine.directions.map(
                        (item) => BulletLine(text: item),
                      ),
                      const SizedBox(height: 18),
                      Text(
                        'Safety & storage',
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                      const SizedBox(height: 10),
                      RoundedCard(
                        child: Column(
                          children: const [
                            SummaryRow(
                              label: 'Prescription',
                              value: 'Not required',
                            ),
                            SummaryRow(
                              label: 'Storage',
                              value: 'Cool & dry place',
                            ),
                            SummaryRow(
                              label: 'Return window',
                              value: '10 days',
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 100),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

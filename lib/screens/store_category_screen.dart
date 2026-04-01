import 'package:flutter/material.dart';

import '../app/route_paths.dart';
import '../controllers/cart_controller.dart';
import '../data/demo_medicines.dart';
import '../models/medicine.dart';
import '../widgets/common_widgets.dart';

class StoreCategoryArgs {
  const StoreCategoryArgs({required this.title, this.category});

  final String title;
  final String? category;
}

class StoreCategoryScreen extends StatefulWidget {
  const StoreCategoryScreen({super.key, required this.args});

  final StoreCategoryArgs args;

  @override
  State<StoreCategoryScreen> createState() => _StoreCategoryScreenState();
}

class _StoreCategoryScreenState extends State<StoreCategoryScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _query = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<Medicine> get _items {
    final base = widget.args.category == null
        ? demoMedicines
        : demoMedicines
              .where((m) => m.category == widget.args.category)
              .toList(growable: false);
    if (_query.isEmpty) return base;
    final q = _query.toLowerCase();
    return base
        .where(
          (m) =>
              m.name.toLowerCase().contains(q) ||
              m.brand.toLowerCase().contains(q) ||
              m.category.toLowerCase().contains(q),
        )
        .toList(growable: false);
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final items = _items;
    final width = MediaQuery.sizeOf(context).width;
    final crossAxisCount = width >= 1100
        ? 4
        : width >= 760
        ? 3
        : 2;

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: Column(
        children: [
          Container(
            color: scheme.primary,
            child: SafeArea(
              bottom: false,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(10, 10, 10, 10),
                child: Column(
                  children: [
                    Row(
                      children: [
                        IconButton(
                          onPressed: () => Navigator.pop(context),
                          icon: Icon(Icons.arrow_back, color: scheme.onPrimary),
                        ),
                        Expanded(
                          child: Text(
                            widget.args.title,
                            style: Theme.of(context).textTheme.titleLarge
                                ?.copyWith(
                                  color: scheme.onPrimary,
                                  fontSize: 20,
                                ),
                          ),
                        ),
                        const _TopBarCartButton(),
                      ],
                    ),
                    TextField(
                      controller: _searchController,
                      onChanged: (value) =>
                          setState(() => _query = value.trim()),
                      decoration: InputDecoration(
                        hintText: 'Search in ${widget.args.title}',
                        prefixIcon: const Icon(Icons.search),
                        filled: true,
                        fillColor: scheme.surface,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(28),
                          borderSide: BorderSide.none,
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(28),
                          borderSide: BorderSide(
                            color: scheme.secondary,
                            width: 1.4,
                          ),
                        ),
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 10,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          Expanded(
            child: items.isEmpty
                ? Center(
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: RoundedCard(
                        child: Text(
                          'No products found in this category.',
                          style: Theme.of(context).textTheme.bodyLarge,
                        ),
                      ),
                    ),
                  )
                : GridView.builder(
                    padding: const EdgeInsets.fromLTRB(10, 10, 10, 20),
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: crossAxisCount,
                      mainAxisSpacing: 10,
                      crossAxisSpacing: 10,
                      childAspectRatio: crossAxisCount == 2 ? 0.72 : 0.82,
                    ),
                    itemCount: items.length,
                    itemBuilder: (context, index) {
                      final medicine = items[index];
                      return _CategoryProductCard(
                        medicine: medicine,
                        onTap: () => Navigator.pushNamed(
                          context,
                          RoutePaths.detail,
                          arguments: medicine,
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

class _CategoryProductCard extends StatelessWidget {
  const _CategoryProductCard({required this.medicine, required this.onTap});

  final Medicine medicine;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final cart = CartScope.of(context);
    final mrp = medicine.price * 1.25;
    return Material(
      color: scheme.surface,
      borderRadius: BorderRadius.circular(18),
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: medicine.color.withValues(alpha: 0.28),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  alignment: Alignment.center,
                  child: Icon(
                    Icons.medication,
                    size: 34,
                    color: scheme.primary,
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                medicine.name,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: scheme.onSurface,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                formatPrice(medicine.price),
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  color: scheme.onSurface,
                  fontSize: 16,
                ),
              ),
              Text(
                formatPrice(mrp),
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  decoration: TextDecoration.lineThrough,
                ),
              ),
              const SizedBox(height: 6),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton(
                  style: OutlinedButton.styleFrom(
                    minimumSize: const Size.fromHeight(42),
                    alignment: Alignment.center,
                    textStyle: const TextStyle(
                      fontWeight: FontWeight.w700,
                      height: 1.1,
                    ),
                  ),
                  onPressed: () => cart.add(medicine),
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
    );
  }
}

class _TopBarCartButton extends StatelessWidget {
  const _TopBarCartButton();

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final cart = CartScope.of(context);
    return AnimatedBuilder(
      animation: cart,
      builder: (context, child) {
        return Stack(
          clipBehavior: Clip.none,
          children: [
            IconButton(
              onPressed: () => Navigator.pushNamed(context, RoutePaths.cart),
              icon: Icon(Icons.shopping_cart_outlined, color: scheme.onPrimary),
            ),
            if (cart.itemCount > 0)
              Positioned(
                top: 4,
                right: 4,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 5,
                    vertical: 2,
                  ),
                  decoration: BoxDecoration(
                    color: scheme.secondary,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    '${cart.itemCount}',
                    style: TextStyle(
                      color: scheme.onSecondary,
                      fontSize: 10,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
          ],
        );
      },
    );
  }
}

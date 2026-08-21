import 'package:flutter/material.dart';

import '../app/app_services.dart';
import '../app/route_paths.dart';
import '../controllers/cart_controller.dart';
import '../models/medicine.dart';
import 'store_category_screen.dart';
import '../widgets/common_widgets.dart';
import '../widgets/medicine_details/medicine_image.dart';

class MedicineListScreen extends StatefulWidget {
  const MedicineListScreen({super.key});

  @override
  State<MedicineListScreen> createState() => _MedicineListScreenState();
}

class _MedicineListScreenState extends State<MedicineListScreen> {
  final TextEditingController _searchController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  final List<Medicine> _allMedicines = [];
  String _query = '';
  String? _activeCategory;
  _SortOption _sortOption = _SortOption.relevance;
  bool _isLoading = true;
  bool _didLoad = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_didLoad) return;
    _didLoad = true;
    _loadMedicines();
  }

  Future<void> _loadMedicines() async {
    final medicines = await AppServicesScope.of(
      context,
    ).medicineRepository.fetchMedicines();
    if (!mounted) return;
    setState(() {
      _allMedicines
        ..clear()
        ..addAll(medicines);
      _isLoading = false;
    });
  }

  List<Medicine> get _filtered {
    final q = _query.toLowerCase();
    final filtered = _allMedicines
        .where((m) {
          final matchesQuery =
              q.isEmpty ||
              m.name.toLowerCase().contains(q) ||
              m.brand.toLowerCase().contains(q) ||
              m.category.toLowerCase().contains(q);
          final matchesCategory =
              _activeCategory == null || m.category == _activeCategory;
          return matchesQuery && matchesCategory;
        })
        .toList(growable: false);

    switch (_sortOption) {
      case _SortOption.relevance:
        break;
      case _SortOption.priceLowHigh:
        filtered.sort((a, b) => a.price.compareTo(b.price));
      case _SortOption.priceHighLow:
        filtered.sort((a, b) => b.price.compareTo(a.price));
      case _SortOption.ratingHighLow:
        filtered.sort((a, b) => b.rating.compareTo(a.rating));
    }

    return filtered;
  }

  @override
  void dispose() {
    _searchController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  Future<void> _openFilterSheet() async {
    final selected = await showModalBottomSheet<_FilterSelection>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (context) {
        var selectedSort = _sortOption;
        var selectedCategory = _activeCategory;
        final keyboardInset = MediaQuery.viewInsetsOf(context).bottom;
        return FractionallySizedBox(
          heightFactor: 0.88,
          child: StatefulBuilder(
            builder: (context, setModalState) {
              final scheme = Theme.of(context).colorScheme;
              return Padding(
                padding: EdgeInsets.fromLTRB(16, 8, 16, 16 + keyboardInset),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16),
                        gradient: LinearGradient(
                          colors: [
                            scheme.primary.withValues(alpha: 0.16),
                            scheme.secondary.withValues(alpha: 0.12),
                          ],
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Sort & filter',
                            style: Theme.of(context).textTheme.titleLarge,
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'Refine results by sorting and category',
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 12),
                    Expanded(
                      child: SingleChildScrollView(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Sort by',
                              style: Theme.of(context).textTheme.titleMedium,
                            ),
                            const SizedBox(height: 8),
                            for (final option in _SortOption.values)
                              Padding(
                                padding: const EdgeInsets.only(bottom: 8),
                                child: _SortOptionTile(
                                  label: option.label,
                                  icon: option.icon,
                                  selected: selectedSort == option,
                                  onTap: () => setModalState(
                                    () => selectedSort = option,
                                  ),
                                ),
                              ),
                            const SizedBox(height: 6),
                            Text(
                              'Category',
                              style: Theme.of(context).textTheme.titleMedium,
                            ),
                            const SizedBox(height: 8),
                            Wrap(
                              spacing: 8,
                              runSpacing: 8,
                              children: [
                                ChoiceChip(
                                  label: const Text('All'),
                                  selected: selectedCategory == null,
                                  onSelected: (_) => setModalState(
                                    () => selectedCategory = null,
                                  ),
                                ),
                                for (final item in _shopCategories)
                                  ChoiceChip(
                                    label: Text(item.label),
                                    selected: selectedCategory == item.category,
                                    onSelected: (_) => setModalState(() {
                                      selectedCategory = item.category;
                                    }),
                                  ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                          child: OutlinedButton(
                            onPressed: () => Navigator.pop(
                              context,
                              const _FilterSelection(
                                sortOption: _SortOption.relevance,
                                category: null,
                              ),
                            ),
                            child: const Text('Reset'),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: FilledButton(
                            onPressed: () => Navigator.pop(
                              context,
                              _FilterSelection(
                                sortOption: selectedSort,
                                category: selectedCategory,
                              ),
                            ),
                            child: const Text('Apply'),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              );
            },
          ),
        );
      },
    );

    if (selected == null) return;
    setState(() {
      _sortOption = selected.sortOption;
      _activeCategory = selected.category;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return Scaffold(
        body: Stack(
          children: [
            const DecorativeBackdrop(style: BackdropStyle.ocean),
            const SafeArea(child: Center(child: CircularProgressIndicator())),
          ],
        ),
      );
    }

    final scheme = Theme.of(context).colorScheme;
    final results = _filtered;
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: Stack(
        children: [
          Column(
            children: [
              _StoreTopBar(
                controller: _searchController,
                onChanged: (value) => setState(() => _query = value.trim()),
                onOpenFilter: _openFilterSheet,
              ),
              Expanded(
                child: CustomScrollView(
                  controller: _scrollController,
                  slivers: [
                    SliverToBoxAdapter(
                      child: Container(
                        color: scheme.surface,
                        padding: const EdgeInsets.fromLTRB(10, 10, 10, 8),
                        child: SizedBox(
                          height: 86,
                          child: ListView.separated(
                            scrollDirection: Axis.horizontal,
                            itemCount: _shopCategories.length,
                            separatorBuilder: (_, _) =>
                                const SizedBox(width: 14),
                            itemBuilder: (context, index) {
                              final item = _shopCategories[index];
                              return _CategoryCircle(
                                item: item,
                                onTap: () => Navigator.pushNamed(
                                  context,
                                  RoutePaths.storeCategory,
                                  arguments: StoreCategoryArgs(
                                    title: item.pageTitle,
                                    category: item.category,
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                      ),
                    ),
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(8, 8, 8, 0),
                        child: Container(
                          padding: const EdgeInsets.all(14),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20),
                            gradient: LinearGradient(
                              colors: [scheme.primary, scheme.secondary],
                            ),
                          ),
                          child: Row(
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Super Saver Deals',
                                      style: Theme.of(context)
                                          .textTheme
                                          .titleLarge
                                          ?.copyWith(
                                            color: scheme.onPrimary,
                                            fontWeight: FontWeight.w800,
                                          ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      'Extra 20% off on medicines and wellness',
                                      style: TextStyle(color: scheme.onPrimary),
                                    ),
                                  ],
                                ),
                              ),
                              FilledButton(
                                onPressed: () {},
                                style: FilledButton.styleFrom(
                                  backgroundColor: scheme.surface,
                                  foregroundColor: scheme.primary,
                                ),
                                child: const Text('Shop now'),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(10, 14, 10, 8),
                        child: Row(
                          children: [
                            Text(
                              'Top Offers',
                              style: Theme.of(context).textTheme.titleLarge,
                            ),
                            const Spacer(),
                            TextButton(
                              onPressed: () {
                                setState(() {
                                  _query = '';
                                  _searchController.clear();
                                  _activeCategory = null;
                                  _sortOption = _SortOption.ratingHighLow;
                                });
                              },
                              child: const Text('View all'),
                            ),
                          ],
                        ),
                      ),
                    ),
                    SliverToBoxAdapter(
                      child: SizedBox(
                        height: 196,
                        child: ListView.separated(
                          padding: const EdgeInsets.symmetric(horizontal: 10),
                          scrollDirection: Axis.horizontal,
                          itemCount: _allMedicines.length,
                          separatorBuilder: (_, _) => const SizedBox(width: 10),
                          itemBuilder: (context, index) {
                            final medicine = _allMedicines[index];
                            return _DealTile(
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
                    ),
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(10, 6, 10, 10),
                        child: Text(
                          'All Products (${results.length})',
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                      ),
                    ),
                    if (results.isEmpty)
                      SliverToBoxAdapter(
                        child: Padding(
                          padding: const EdgeInsets.all(10),
                          child: RoundedCard(
                            child: Text(
                              'No products found for "$_query"',
                              style: Theme.of(context).textTheme.bodyMedium,
                            ),
                          ),
                        ),
                      )
                    else
                      SliverPadding(
                        padding: const EdgeInsets.fromLTRB(10, 0, 10, 108),
                        sliver: SliverLayoutBuilder(
                          builder: (context, constraints) {
                            final crossAxisCount =
                                (constraints.crossAxisExtent / 180)
                                    .floor()
                                    .clamp(1, 4);
                            return SliverGrid(
                              delegate: SliverChildBuilderDelegate((
                                context,
                                index,
                              ) {
                                final medicine = results[index];
                                return _ProductCard(
                                  medicine: medicine,
                                  onTap: () => Navigator.pushNamed(
                                    context,
                                    RoutePaths.detail,
                                    arguments: medicine,
                                  ),
                                );
                              }, childCount: results.length),
                              gridDelegate:
                                  SliverGridDelegateWithFixedCrossAxisCount(
                                    crossAxisCount: crossAxisCount,
                                    mainAxisSpacing: 10,
                                    crossAxisSpacing: 10,
                                    childAspectRatio: crossAxisCount == 1
                                        ? 1.55
                                        : crossAxisCount == 2
                                        ? 0.66
                                        : 0.76,
                                  ),
                            );
                          },
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),
          _FloatingSortFilterBar(
            onOpenFilter: _openFilterSheet,
            sortLabel: _sortOption.shortLabel,
            hasActiveFilter: _activeCategory != null,
            onCycleSort: () {
              final next =
                  (_SortOption.values.indexOf(_sortOption) + 1) %
                  _SortOption.values.length;
              setState(() => _sortOption = _SortOption.values[next]);
            },
          ),
        ],
      ),
    );
  }
}

class _StoreTopBar extends StatelessWidget {
  const _StoreTopBar({
    required this.controller,
    required this.onChanged,
    required this.onOpenFilter,
  });

  final TextEditingController controller;
  final ValueChanged<String> onChanged;
  final VoidCallback onOpenFilter;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      color: scheme.primary,
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(10, 8, 10, 10),
          child: Row(
            children: [
              Expanded(
                child: TextField(
                  controller: controller,
                  onChanged: onChanged,
                  decoration: InputDecoration(
                    hintText: 'Search for medicines, wellness products',
                    prefixIcon: const Icon(Icons.search),
                    suffixIcon: IconButton(
                      icon: const Icon(Icons.tune),
                      onPressed: onOpenFilter,
                    ),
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
                      horizontal: 10,
                      vertical: 10,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Container(
                decoration: BoxDecoration(
                  color: scheme.surface.withValues(alpha: 0.18),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const _TopBarCartButton(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _FloatingSortFilterBar extends StatelessWidget {
  const _FloatingSortFilterBar({
    required this.onOpenFilter,
    required this.sortLabel,
    required this.hasActiveFilter,
    required this.onCycleSort,
  });

  final VoidCallback onOpenFilter;
  final String sortLabel;
  final bool hasActiveFilter;
  final VoidCallback onCycleSort;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final bottomInset = MediaQuery.paddingOf(context).bottom;
    return Positioned(
      left: 12,
      right: 12,
      bottom: 12 + (bottomInset > 0 ? 2 : 0),
      child: SafeArea(
        top: false,
        child: Material(
          color: Colors.transparent,
          child: LayoutBuilder(
            builder: (context, constraints) {
              final compact = constraints.maxWidth < 340;
              return AnimatedContainer(
                duration: const Duration(milliseconds: 180),
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      scheme.surface.withValues(alpha: 0.98),
                      scheme.surfaceContainerHighest.withValues(alpha: 0.86),
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: scheme.outlineVariant),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.1),
                      blurRadius: 18,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: compact
                    ? Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          SizedBox(
                            width: double.infinity,
                            child: FilledButton.tonalIcon(
                              onPressed: onOpenFilter,
                              icon: const Icon(Icons.filter_list),
                              label: Text(
                                hasActiveFilter
                                    ? 'Filter • 1 active'
                                    : 'Filter',
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ),
                          const SizedBox(height: 8),
                          SizedBox(
                            width: double.infinity,
                            child: FilledButton.tonalIcon(
                              onPressed: onCycleSort,
                              icon: const Icon(Icons.swap_vert),
                              label: Text(
                                'Sort: $sortLabel',
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ),
                        ],
                      )
                    : Row(
                        children: [
                          Expanded(
                            child: FilledButton.tonalIcon(
                              onPressed: onOpenFilter,
                              icon: const Icon(Icons.filter_list),
                              label: Text(
                                hasActiveFilter
                                    ? 'Filter • 1 active'
                                    : 'Filter',
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Container(
                            height: 24,
                            width: 1,
                            color: scheme.outlineVariant,
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: FilledButton.tonalIcon(
                              onPressed: onCycleSort,
                              icon: const Icon(Icons.swap_vert),
                              label: Text(
                                'Sort: $sortLabel',
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ),
                        ],
                      ),
              );
            },
          ),
        ),
      ),
    );
  }
}

class _SortOptionTile extends StatelessWidget {
  const _SortOptionTile({
    required this.label,
    required this.icon,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final IconData icon;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
          decoration: BoxDecoration(
            color: selected
                ? scheme.primary.withValues(alpha: 0.12)
                : scheme.surface,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: selected ? scheme.primary : scheme.outlineVariant,
            ),
          ),
          child: Row(
            children: [
              Icon(icon, color: selected ? scheme.primary : scheme.onSurface),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  label,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontWeight: selected ? FontWeight.w700 : FontWeight.w600,
                  ),
                ),
              ),
              Icon(
                selected ? Icons.check_circle : Icons.radio_button_unchecked,
                size: 18,
                color: selected ? scheme.primary : scheme.onSurfaceVariant,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DealTile extends StatelessWidget {
  const _DealTile({required this.medicine, required this.onTap});

  final Medicine medicine;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final discount = 10 + (medicine.rating * 3).toInt();
    return SizedBox(
      width: 160,
      child: Material(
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
                Align(
                  alignment: Alignment.topRight,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 6,
                      vertical: 2,
                    ),
                    decoration: BoxDecoration(
                      color: scheme.primary,
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Text(
                      '$discount% OFF',
                      style: TextStyle(
                        color: scheme.onPrimary,
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
                const Spacer(),
                Text(
                  medicine.name,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: scheme.onSurface,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  formatPrice(medicine.price),
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    color: scheme.onSurface,
                    fontSize: 18,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Free delivery',
                  style: TextStyle(
                    color: scheme.primary,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _ProductCard extends StatelessWidget {
  const _ProductCard({required this.medicine, required this.onTap});

  final Medicine medicine;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final cart = CartScope.of(context);
    final mrp = medicine.price * 1.25;
    final discountPercent = (((mrp - medicine.price) / mrp) * 100).round();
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
                  child: MedicineImage(
                    medicine: medicine,
                    size: 68,
                    hero: true,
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
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 4,
                      vertical: 2,
                    ),
                    decoration: BoxDecoration(
                      color: scheme.primary,
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Text(
                      medicine.rating.toStringAsFixed(1),
                      style: TextStyle(
                        color: scheme.onPrimary,
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Text(
                      '($discountPercent% off)',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(color: scheme.primary, fontSize: 12),
                    ),
                  ),
                ],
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

class _CategoryItem {
  const _CategoryItem({
    required this.icon,
    required this.label,
    required this.pageTitle,
    required this.category,
  });

  final IconData icon;
  final String label;
  final String pageTitle;
  final String? category;
}

const _shopCategories = [
  _CategoryItem(
    icon: Icons.apps_outlined,
    label: 'All',
    pageTitle: 'All Products',
    category: null,
  ),
  _CategoryItem(
    icon: Icons.healing_outlined,
    label: 'Pain',
    pageTitle: 'Pain Relief',
    category: 'Pain Relief',
  ),
  _CategoryItem(
    icon: Icons.air_outlined,
    label: 'Allergy',
    pageTitle: 'Allergy',
    category: 'Allergy',
  ),
  _CategoryItem(
    icon: Icons.shield_outlined,
    label: 'Immunity',
    pageTitle: 'Immunity',
    category: 'Immunity',
  ),
  _CategoryItem(
    icon: Icons.monitor_heart_outlined,
    label: 'Diabetes',
    pageTitle: 'Diabetes',
    category: 'Diabetes',
  ),
  _CategoryItem(
    icon: Icons.spa_outlined,
    label: 'Skin',
    pageTitle: 'Skin Care',
    category: 'Skin Care',
  ),
  _CategoryItem(
    icon: Icons.masks_outlined,
    label: 'Cold & Flu',
    pageTitle: 'Cold & Flu',
    category: 'Cold & Flu',
  ),
];

class _CategoryCircle extends StatelessWidget {
  const _CategoryCircle({required this.item, required this.onTap});

  final _CategoryItem item;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 2),
          child: Column(
            children: [
              Container(
                height: 52,
                width: 52,
                decoration: BoxDecoration(
                  color: scheme.primaryContainer,
                  borderRadius: BorderRadius.circular(26),
                ),
                child: Icon(item.icon, color: scheme.primary),
              ),
              const SizedBox(height: 6),
              Text(
                item.label,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: scheme.onSurface,
                  fontWeight: FontWeight.w600,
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

enum _SortOption { relevance, priceLowHigh, priceHighLow, ratingHighLow }

extension on _SortOption {
  String get label {
    switch (this) {
      case _SortOption.relevance:
        return 'Relevance';
      case _SortOption.priceLowHigh:
        return 'Price: low to high';
      case _SortOption.priceHighLow:
        return 'Price: high to low';
      case _SortOption.ratingHighLow:
        return 'Rating: high to low';
    }
  }

  String get shortLabel {
    switch (this) {
      case _SortOption.relevance:
        return 'Relevance';
      case _SortOption.priceLowHigh:
        return 'Low-High';
      case _SortOption.priceHighLow:
        return 'High-Low';
      case _SortOption.ratingHighLow:
        return 'Top Rated';
    }
  }

  IconData get icon {
    switch (this) {
      case _SortOption.relevance:
        return Icons.auto_awesome_outlined;
      case _SortOption.priceLowHigh:
        return Icons.south_rounded;
      case _SortOption.priceHighLow:
        return Icons.north_rounded;
      case _SortOption.ratingHighLow:
        return Icons.star_outline_rounded;
    }
  }
}

class _FilterSelection {
  const _FilterSelection({required this.sortOption, required this.category});

  final _SortOption sortOption;
  final String? category;
}

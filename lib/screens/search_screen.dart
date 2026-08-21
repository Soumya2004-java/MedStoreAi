import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';

import '../app/route_paths.dart';
import '../data/demo_medicines.dart';
import '../models/medicine.dart';
import '../widgets/app_bottom_nav.dart';
import '../widgets/common_widgets.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  static const List<String> _filters = [
    'All',
    'Pain Relief',
    'Allergy',
    'Immunity',
    'Diabetes',
    'Skin Care',
    'Cold & Flu',
  ];

  final TextEditingController _controller = TextEditingController();
  Timer? _queryDebounce;
  String _query = '';
  String _activeFilter = 'All';

  @override
  void initState() {
    super.initState();
    _query = _controller.text.trim().toLowerCase();
    _controller.addListener(_onQueryChanged);
  }

  @override
  void dispose() {
    _queryDebounce?.cancel();
    _controller.removeListener(_onQueryChanged);
    _controller.dispose();
    super.dispose();
  }

  void _onQueryChanged() {
    _queryDebounce?.cancel();
    _queryDebounce = Timer(const Duration(milliseconds: 100), () {
      if (!mounted) return;
      final nextQuery = _controller.text.trim().toLowerCase();
      if (nextQuery == _query) return;
      setState(() => _query = nextQuery);
    });
  }

  List<Medicine> get _filteredMedicines {
    return demoMedicines
        .where((medicine) {
          final matchesQuery =
              _query.isEmpty || medicine.name.toLowerCase().contains(_query);
          final matchesFilter =
              _activeFilter == 'All' || medicine.category == _activeFilter;
          return matchesQuery && matchesFilter;
        })
        .toList(growable: false);
  }

  Future<void> _openSearchActions() async {
    final action = await showModalBottomSheet<String>(
      context: context,
      showDragHandle: true,
      builder: (context) {
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: const Icon(Icons.refresh),
                title: const Text('Reset search'),
                subtitle: const Text('Clear text and switch filter to All'),
                onTap: () => Navigator.pop(context, 'reset'),
              ),
              ListTile(
                leading: const Icon(Icons.grid_view_outlined),
                title: const Text('Open full store'),
                subtitle: const Text(

                  'Browse all products with deals and categories',
                ),
                onTap: () => Navigator.pop(context, 'store'),
              ),
            ],
          ),
        );
      },
    );

    if (!mounted || action == null) return;
    if (action == 'reset') {
      _controller.clear();
      setState(() {
        _query = '';
        _activeFilter = 'All';
      });
      return;
    }
    if (action == 'store') {




      Navigator.pushNamed(context, RoutePaths.list);
    }
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final results = _filteredMedicines;
    return Scaffold(
      bottomNavigationBar: AppBottomNav(
        currentIndex: 2,
        onSelected: (index) {
          if (index == 2) return;
          Navigator.pushNamedAndRemoveUntil(
            context,
            RoutePaths.home,
            (route) => false,
            arguments: index,
          );
        },
      ),
      body: SafeArea(
        top: true,
        bottom: false,
        left: false,
        right: false,
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Search',
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Find medicine by name or category.',
                          style: Theme.of(context).textTheme.bodyMedium,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                  CartIconButton(
                    onPressed: () =>
                        Navigator.pushNamed(context, RoutePaths.cart),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: TextField(
                controller: _controller,
                decoration: InputDecoration(
                  prefixIcon: const Icon(Icons.search),
                  hintText: 'Search by name, category, or brand',
                  suffixIcon: IconButton(
                    icon: const Icon(Icons.tune),
                    onPressed: _openSearchActions,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              height: 44,
              child: ListView.separated(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                scrollDirection: Axis.horizontal,
                itemBuilder: (context, index) {
                  final label = _filters[index];
                  return ChoiceChip(
                    label: Text(label),
                    selected: _activeFilter == label,
                    onSelected: (_) => setState(() => _activeFilter = label),
                    selectedColor: Theme.of(context).colorScheme.primary,
                    labelStyle: TextStyle(
                      color: _activeFilter == label
                          ? Colors.white
                          : const Color(0xFF0E2C2B),
                    ),
                  );
                },
                separatorBuilder: (context, index) => const SizedBox(width: 8),
                itemCount: _filters.length,
              ),
            ),
            const SizedBox(height: 12),
            Expanded(
              child: ScrollTopHide(
                overlayColor: scheme.surface,
                child: ListView(
                  scrollCacheExtent: const ScrollCacheExtent.pixels(800),
                  padding: const EdgeInsets.all(20),
                  children: [
                    AnimatedSwitcher(
                      duration: const Duration(milliseconds: 300),
                      child: Text(
                        '${results.length} medicines found',
                        key: ValueKey(results.length),
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                    ),
                    const SizedBox(height: 12),
                    if (_query.isEmpty) const SearchSuggestionCard(),
                    if (_query.isEmpty) const SizedBox(height: 16),
                    for (var i = 0; i < results.length; i++)
                      RepaintBoundary(
                        child: StaggeredReveal(
                          index: i,
                          child: MedicineRowTile(
                            medicine: results[i],
                            onTap: () => Navigator.pushNamed(
                              context,
                              RoutePaths.detail,
                              arguments: results[i],
                            ),
                          ),
                        ),
                      ),
                    const SizedBox(height: 20),
                    InfoBanner(
                      title: 'Need suggestions?',
                      subtitle:
                          'Upload a prescription or chat with a doctor in minutes.',
                      actionLabel: 'Browse list',
                      onPressed: () =>
                          Navigator.pushNamed(context, RoutePaths.list),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

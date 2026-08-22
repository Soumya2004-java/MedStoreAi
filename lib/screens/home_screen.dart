import 'dart:async';

// HomeScreen for MedStore - Medicine Delivery App
// Theme-aware home screen for MedStore.

import 'package:flutter/material.dart';
import '../app/route_paths.dart';
import '../controllers/cart_controller.dart';
import '../data/demo_medicines.dart';
import '../widgets/home_theme.dart';
import '../widgets/home_widgets.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key, this.onOpenStore, this.onSelectTab});

  final VoidCallback? onOpenStore;
  final ValueChanged<int>? onSelectTab;

  @override
  Widget build(BuildContext context) {
    final palette = HomeTheme.of(context);
    return Scaffold(
      backgroundColor: palette.background,
      body: SafeArea(
        top: true,
        bottom: false,
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 14, 8, 8),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(child: _buildHeader(context)),
                    _buildIconButtonWithBadge(
                      context: context,
                      icon: Icons.notifications_outlined,
                      tooltip: 'Notifications',
                      badgeLabel: '2',
                      badgeColor: palette.primary,
                      onTap: () => ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('No new notifications.')),
                      ),
                    ),
                    IconButton(
                      tooltip: 'My profile',
                      icon: Icon(
                        Icons.account_circle_outlined,
                        color: palette.textPrimary,
                      ),
                      onPressed: () => Navigator.pushNamed(
                        context,
                        RoutePaths.patientProfile,
                      ),
                    ),
                    _buildIconButtonWithBadge(
                      context: context,
                      icon: Icons.shopping_bag_outlined,
                      tooltip: 'Cart',
                      badgeLabel:
                          CartScope.maybeOf(context)?.itemCount.toString() ??
                          '0',
                      badgeColor: palette.primary,
                      onTap: () =>
                          Navigator.pushNamed(context, RoutePaths.cart),
                    ),
                  ],
                ),
              ),
            ),

            // Search bar
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 16,
                ),
                child: _buildSearchBar(context),
              ),
            ),

            // Quick actions row (4 columns)
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: _buildQuickActions(context),
              ),
            ),

            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 20, 16, 0),
                child: _buildHealthTrackerSection(context),
              ),
            ),

            // Promo banner carousel
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 20,
                ),
                child: _buildPromoCarousel(context),
              ),
            ),

            // Category grid (5 columns x 2 rows)
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: _buildCategoryGrid(context),
              ),
            ),

            // AI Assistant promo card
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 20,
                ),
                child: AIAssistantPromoCard(onTap: () => onSelectTab?.call(4)),
              ),
            ),

            // Trending Medicines section
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: _buildTrendingMedicines(context),
              ),
            ),

            // Bottom promo cards row
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 20,
                ),
                child: _buildBottomPromoCards(context),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Header with greeting, location, and delivery time
  Widget _buildHeader(BuildContext context) {
    final palette = HomeTheme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Line 1: "Good morning," + "Soumyadeep 👋"
        FittedBox(
          alignment: Alignment.centerLeft,
          fit: BoxFit.scaleDown,
          child: RichText(
            text: TextSpan(
              children: [
                TextSpan(
                  text: 'Good morning, ',
                  style: TextStyle(
                    color: palette.textSecondary,
                    fontSize: 18,
                    fontWeight: FontWeight.w400,
                  ),
                ),
                TextSpan(
                  text: 'Soumyadeep 👋',
                  style: TextStyle(
                    color: palette.textPrimary,
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 8),

        // Line 2: Location pin + "Kolkata, West Bengal" + chevron
        FittedBox(
          alignment: Alignment.centerLeft,
          fit: BoxFit.scaleDown,
          child: Row(
            children: [
              Icon(
                Icons.location_on_rounded,
                color: palette.textSecondary,
                size: 18,
              ),
              SizedBox(width: 4),
              Text(
                'Kolkata, West Bengal',
                style: TextStyle(color: palette.textPrimary, fontSize: 14),
              ),
              SizedBox(width: 4),
              Icon(
                Icons.keyboard_arrow_down,
                color: palette.textSecondary,
                size: 20,
              ),
            ],
          ),
        ),
        const SizedBox(height: 4),

        // Line 3: Scooter + "Deliver in" + "22 mins"
        FittedBox(
          alignment: Alignment.centerLeft,
          fit: BoxFit.scaleDown,
          child: Row(
            children: [
              Icon(
                Icons.local_shipping,
                color: palette.textSecondary,
                size: 18,
              ),
              SizedBox(width: 4),
              Text(
                'Deliver in ',
                style: TextStyle(color: palette.textSecondary, fontSize: 14),
              ),
              Text(
                '22 mins',
                style: TextStyle(
                  color: palette.primary,
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  /// Build icon button with badge
  Widget _buildIconButtonWithBadge({
    required BuildContext context,
    required IconData icon,
    required String badgeLabel,
    required Color badgeColor,
    required VoidCallback onTap,
    String? tooltip,
  }) {
    final palette = HomeTheme.of(context);
    return Stack(
      clipBehavior: Clip.none,
      children: [
        IconButton(
          tooltip: tooltip,
          icon: Icon(icon, color: palette.textPrimary),
          onPressed: onTap,
        ),
        // Orange badge
        Positioned(
          right: 6,
          top: 6,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
            decoration: BoxDecoration(
              color: badgeColor,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              badgeLabel,
              style: TextStyle(
                color: palette.onPrimary,
                fontSize: 10,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ),
      ],
    );
  }

  /// Search bar with mint-green border/glow
  Widget _buildSearchBar(BuildContext context) {
    final palette = HomeTheme.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      decoration: BoxDecoration(
        color: palette.card,
        borderRadius: BorderRadius.circular(28),
        border: Border.all(
          color: palette.primary.withValues(alpha: 0.5),
          width: 1,
        ),
      ),
      child: Row(
        children: [
          Icon(Icons.search, color: palette.textSecondary),
          const SizedBox(width: 12),
          Expanded(
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Search medicines, doctors, symptoms...',
                hintStyle: TextStyle(color: palette.textSecondary),
                border: InputBorder.none,
                enabledBorder: InputBorder.none,
                focusedBorder: InputBorder.none,
              ),
            ),
          ),
          // Mic icon
          IconButton(
            tooltip: 'Voice search',
            icon: Icon(Icons.mic, color: palette.textSecondary),
            onPressed: () {},
            constraints: const BoxConstraints.tightFor(width: 40, height: 40),
            padding: EdgeInsets.zero,
          ),
          // Scan/frame icon
          IconButton(
            tooltip: 'Scan prescription',
            icon: Icon(Icons.qr_code_scanner, color: palette.textSecondary),
            onPressed: () =>
                Navigator.pushNamed(context, RoutePaths.prescriptionScanner),
            constraints: const BoxConstraints.tightFor(width: 40, height: 40),
            padding: EdgeInsets.zero,
          ),
        ],
      ),
    );
  }

  /// Quick actions row (4 columns, rounded-square badges)
  Widget _buildQuickActions(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: BuildQuickActionCard(
            icon: Icons.camera_alt_outlined,
            label: 'Upload\nPrescription',
            color: HomeTheme.uploadPrescriptionBadge,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: BuildQuickActionCard(
            icon: Icons.medical_services_outlined,
            label: 'Consult\nDoctor',
            color: HomeTheme.consultDoctorBadge,
            onTap: () => Navigator.pushNamed(context, RoutePaths.doctorList),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: BuildQuickActionCard(
            icon: Icons.smart_toy_outlined,
            label: 'Ask\nMedStore AI',
            color: HomeTheme.askAiBadge,
            onTap: () => Navigator.pushNamed(context, RoutePaths.doctorChat),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: BuildQuickActionCard(
            icon: Icons.refresh_outlined,
            label: 'Reorder\nMedicines',
            color: HomeTheme.reorderBadge,
          ),
        ),
      ],
    );
  }

  Widget _buildHealthTrackerSection(BuildContext context) {
    final palette = HomeTheme.of(context);
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: () => onSelectTab?.call(3),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: palette.primary.withValues(alpha: 0.12),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: palette.primary.withValues(alpha: 0.25)),
          ),
          child: Row(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: HomeTheme.healthTrackerBadge,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: const Icon(
                  Icons.monitor_heart_outlined,
                  color: Colors.white,
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Health Tracker',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        color: palette.textPrimary,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Keep an eye on your daily health goals.',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: palette.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
              Icon(Icons.arrow_forward_ios, size: 16, color: palette.primary),
            ],
          ),
        ),
      ),
    );
  }

  /// Promo banner carousel (horizontal swipeable)
  Widget _buildPromoCarousel(BuildContext context) {
    final promos = [
      _buildOfferBanner(
        context,
        imagePath: 'assets/Images/img_1.png',
        eyebrow: 'EVERYDAY WELLNESS',
        title: '20% OFF',
        subtitle: 'On all medicines',
        code: 'MED20',
        colors: const [Color(0xFF0C6856), Color(0xFF27A98D)],
        onTap: onOpenStore,
      ),
      _buildOfferBanner(
        context,
        imagePath: 'assets/Images/img_2.png',
        eyebrow: 'NEW MEMBER OFFER',
        title: '₹100 OFF',
        subtitle: 'On your first order',
        code: 'WELCOME100',
        colors: const [Color(0xFF145747), Color(0xFF2A9D82)],
        onTap: onOpenStore,
      ),
      _buildOfferBanner(
        context,
        imagePath: 'assets/Images/img_3.png',
        eyebrow: 'HEALTH CHECKS',
        title: 'UP TO 50% OFF',
        subtitle: 'On selected lab tests',
        code: 'LAB50',
        colors: const [Color(0xFF164A74), Color(0xFF2788B9)],
        onTap: () => Navigator.pushNamed(context, RoutePaths.consult),
      ),
    ];

    return SizedBox(
      height: 232,
      child: _AutoSlidingPromoCarousel(promos: promos),
    );
  }

  Widget _buildOfferBanner(
    BuildContext context, {
    required String imagePath,
    required String eyebrow,
    required String title,
    required String subtitle,
    required String code,
    required List<Color> colors,
    VoidCallback? onTap,
  }) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(24),
        onTap: onTap,
        child: Ink(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(24),
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: colors,
            ),
            boxShadow: [
              BoxShadow(
                color: colors.first.withValues(alpha: .25),
                blurRadius: 18,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              Positioned(
                top: -30,
                right: -26,
                child: Container(
                  width: 164,
                  height: 164,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white.withValues(alpha: .10),
                  ),
                ),
              ),
              Positioned(
                right: -10,
                bottom: -2,
                width: 170,
                height: 190,
                child: Image.asset(imagePath, fit: BoxFit.contain),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 20, 124, 18),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: .16),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: Colors.white.withValues(alpha: .30),
                        ),
                      ),
                      child: Text(
                        eyebrow,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 10,
                          fontWeight: FontWeight.w800,
                          letterSpacing: .5,
                        ),
                      ),
                    ),
                    const Spacer(),
                    Text(
                      title,
                      maxLines: 1,
                      style: Theme.of(context).textTheme.headlineMedium
                          ?.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.w900,
                            letterSpacing: -.5,
                          ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      subtitle,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: Colors.white.withValues(alpha: .88),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Text(
                          'Use code',
                          style: TextStyle(color: Colors.white, fontSize: 12),
                        ),
                        const SizedBox(width: 6),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 9,
                            vertical: 5,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            code,
                            style: TextStyle(
                              color: colors.first,
                              fontSize: 11,
                              fontWeight: FontWeight.w900,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// Second promo content for carousel
  // ignore: unused_element
  Widget _buildSecondPromoContent(BuildContext context) {
    final palette = HomeTheme.of(context);
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: palette.primary,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: palette.onPrimary, width: 1),
            ),
            child: Text(
              'EXCLUSIVE',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: palette.onPrimary,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          const SizedBox(height: 12),
          Text(
            '50% OFF',
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
              color: palette.onPrimary,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'On Lab Tests',
            style: Theme.of(
              context,
            ).textTheme.bodyMedium?.copyWith(color: palette.onPrimary),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: palette.onPrimary.withValues(alpha: 0.3),
                  ),
                ),
                child: Text(
                  'Use code:',
                  style: TextStyle(color: palette.onPrimary),
                ),
              ),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: palette.onPrimary),
                ),
                child: Text(
                  'LAB50',
                  style: TextStyle(
                    color: palette.onPrimary,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  /// Third promo content for carousel
  // ignore: unused_element
  Widget _buildThirdPromoContent(BuildContext context) {
    final palette = HomeTheme.of(context);
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: palette.primary,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: palette.onPrimary, width: 1),
            ),
            child: Text(
              'NEW USER',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: palette.onPrimary,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          const SizedBox(height: 12),
          Text(
            '₹100 OFF',
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
              color: palette.onPrimary,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'On First Order',
            style: Theme.of(
              context,
            ).textTheme.bodyMedium?.copyWith(color: palette.onPrimary),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: palette.onPrimary.withValues(alpha: 0.3),
                  ),
                ),
                child: Text(
                  'Use code:',
                  style: TextStyle(color: palette.onPrimary),
                ),
              ),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: palette.onPrimary),
                ),
                child: Text(
                  'WELCOME100',
                  style: TextStyle(
                    color: palette.onPrimary,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  /// Category grid (5 columns x 2 rows)
  Widget _buildCategoryGrid(BuildContext context) {
    final palette = HomeTheme.of(context);
    // Row 1: 5 categories
    final row1 = [
      {
        'icon': Icons.medication,
        'label': 'Medicines',
        'color': HomeTheme.medicinesIconColor,
      },
      {
        'icon': Icons.person_2,
        'label': 'Doctors',
        'color': HomeTheme.doctorsIconColor,
      },
      {
        'icon': Icons.science,
        'label': 'Lab\nTests',
        'color': HomeTheme.labTestsIconColor,
      },
      {
        'icon': Icons.favorite,
        'label': 'Wellness',
        'color': HomeTheme.wellnessIconColor,
      },
      {
        'icon': Icons.baby_changing_station,
        'label': 'Baby\nCare',
        'color': HomeTheme.babyCareIconColor,
      },
    ];

    // Row 2: 5 categories
    final row2 = [
      {
        'icon': Icons.touch_app,
        'label': 'Skin Care',
        'color': HomeTheme.skinCareIconColor,
      },
      {
        'icon': Icons.local_florist,
        'label': 'Ayurveda',
        'color': HomeTheme.ayurvedaIconColor,
      },
      {
        'icon': Icons.local_hospital,
        'label': 'Health\nProducts',
        'color': HomeTheme.healthProductsIconColor,
      },
      {
        'icon': Icons.apple,
        'label': 'Nutrition',
        'color': HomeTheme.nutritionIconColor,
      },
      {
        'icon': Icons.local_drink,
        'label': 'Personal\nCare',
        'color': HomeTheme.personalCareIconColor,
      },
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Categories',
          style: Theme.of(
            context,
          ).textTheme.titleLarge?.copyWith(color: palette.textPrimary),
        ),
        const SizedBox(height: 12),
        // Row 1
        Wrap(
          spacing: 0,
          runSpacing: 12,
          children: row1.map((item) {
            return BuildCategoryItem(
              icon: item['icon'] as IconData,
              label: item['label'] as String,
              color: item['color'] as Color,
            );
          }).toList(),
        ),
        const SizedBox(height: 16),
        // Row 2
        Wrap(
          spacing: 0,
          runSpacing: 12,
          children: row2.map((item) {
            return BuildCategoryItem(
              icon: item['icon'] as IconData,
              label: item['label'] as String,
              color: item['color'] as Color,
            );
          }).toList(),
        ),
      ],
    );
  }

  /// Trending Medicines section (horizontal scrollable)
  Widget _buildTrendingMedicines(BuildContext context) {
    final palette = HomeTheme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Trending Medicines',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                color: palette.textPrimary,
                fontWeight: FontWeight.w700,
              ),
            ),
            TextButton(
              onPressed: () => Navigator.pushNamed(context, RoutePaths.list),
              style: TextButton.styleFrom(foregroundColor: palette.primary),
              child: const Text('View all >'),
            ),
          ],
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 200,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: demoMedicines.length,
            separatorBuilder: (_, index) => const SizedBox(width: 16),
            itemBuilder: (context, index) {
              final medicine = demoMedicines[index];
              return BuildProductCardWithDiscount(
                name: medicine.name,
                strength: medicine.strength,
                price: medicine.price * 0.7, // Simulated discount
                originalPrice: medicine.price,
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
    );
  }

  /// Bottom promo cards row (3 cards + 1 circular robot shortcut)
  Widget _buildBottomPromoCards(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // First promo card: Doctor Consultation
        BuildBottomPromoCard(
          title: 'Book Doctor Consultation',
          subtitle: '/ Starting at ₹199',
          onTap: () => Navigator.pushNamed(context, RoutePaths.consult),
        ),
        const SizedBox(height: 12),
        // Second promo card: Lab Tests
        BuildBottomPromoCard(title: 'Lab Tests', subtitle: '/ Upto 60% OFF'),
        const SizedBox(height: 12),
        // Third promo card with floating AI button
        Stack(
          clipBehavior: Clip.none,
          children: [
            BuildBottomPromoCard(
              title: 'Health Packages',
              subtitle: '/ Starting at ₹699',
            ),
            // Floating circular mint-green button with robot icon
            const Positioned(right: 12, bottom: 0, child: _FloatingAiButton()),
          ],
        ),
      ],
    );
  }

  /// Helper to build promo content
  // ignore: unused_element
  Widget _buildPromoContent(BuildContext context) {
    final palette = HomeTheme.of(context);
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: palette.primary,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // "FLAT" pill badge
          Align(
            alignment: Alignment.topLeft,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: palette.onPrimary, width: 1),
              ),
              child: Text(
                'FLAT',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: palette.onPrimary,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
          const SizedBox(height: 12),
          // "20% OFF"
          Text(
            '20% OFF',
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
              color: palette.onPrimary,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 8),
          // "On all medicines"
          Text(
            'On all medicines',
            style: Theme.of(
              context,
            ).textTheme.bodyMedium?.copyWith(color: palette.onPrimary),
          ),
          const SizedBox(height: 16),
          // "Use code: MED20"
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: palette.onPrimary.withValues(alpha: 0.3),
                  ),
                ),
                child: Text(
                  'Use code:',
                  style: TextStyle(color: palette.onPrimary),
                ),
              ),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: palette.onPrimary),
                ),
                child: Text(
                  'MED20',
                  style: TextStyle(
                    color: palette.onPrimary,
                    fontWeight: FontWeight.w900,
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

class _AutoSlidingPromoCarousel extends StatefulWidget {
  const _AutoSlidingPromoCarousel({required this.promos});

  final List<Widget> promos;

  @override
  State<_AutoSlidingPromoCarousel> createState() =>
      _AutoSlidingPromoCarouselState();
}

class _AutoSlidingPromoCarouselState extends State<_AutoSlidingPromoCarousel> {
  late final PageController _pageController;
  late final Timer _slideTimer;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
    _slideTimer = Timer.periodic(const Duration(seconds: 4), (_) {
      if (!mounted ||
          !_pageController.hasClients ||
          MediaQuery.of(context).disableAnimations) {
        return;
      }

      final nextPage = (_pageController.page?.round() ?? 0) + 1;
      _pageController.animateToPage(
        nextPage,
        duration: const Duration(milliseconds: 420),
        curve: Curves.easeInOut,
      );
    });
  }

  @override
  void dispose() {
    _slideTimer.cancel();
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return PageView.builder(
      controller: _pageController,
      padEnds: false,
      itemBuilder: (context, index) => Padding(
        padding: const EdgeInsets.only(right: 12),
        child: widget.promos[index % widget.promos.length],
      ),
    );
  }
}

/// Floating AI button
class _FloatingAiButton extends StatelessWidget {
  const _FloatingAiButton();

  @override
  Widget build(BuildContext context) {
    final palette = HomeTheme.of(context);
    return Container(
      width: 48,
      height: 48,
      decoration: BoxDecoration(color: palette.primary, shape: BoxShape.circle),
      child: Center(
        child: Icon(Icons.smart_toy, color: palette.onPrimary, size: 24),
      ),
    );
  }
}

/// Custom bottom navigation for MedStore
class MedStoreBottomNav extends StatelessWidget {
  const MedStoreBottomNav({super.key});

  @override
  Widget build(BuildContext context) {
    final palette = HomeTheme.of(context);
    return Container(
      height: 70,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        color: palette.card,
        shape: BoxShape.rectangle,
        borderRadius: BorderRadius.all(Radius.circular(36)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: const [
          BuildBottomNavItem(icon: Icons.home, label: 'Home', isActive: true),
          BuildBottomNavItem(
            icon: Icons.medical_services_outlined,
            label: 'Medicines',
          ),
          BuildBottomNavItem(
            icon: Icons.document_scanner_outlined,
            label: 'Consult',
          ),
          BuildBottomNavItem(
            icon: Icons.receipt_long_outlined,
            label: 'Orders',
          ),
          BuildBottomNavItem(icon: Icons.smart_toy_outlined, label: 'AI'),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';

import '../app/route_paths.dart';
import '../data/demo_medicines.dart';
import '../widgets/common_widgets.dart';

class WishlistScreen extends StatelessWidget {
  const WishlistScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final favorites = demoMedicines.take(4).toList(growable: false);

    return Scaffold(
      body: Stack(
        children: [
          const DecorativeBackdrop(style: BackdropStyle.blush),
          SafeArea(
            top: true,
            bottom: false,
            left: false,
            right: false,
            child: ListView(
              padding: const EdgeInsets.all(20),
              children: [
                Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.arrow_back),
                      onPressed: () => Navigator.pop(context),
                    ),
                    const SizedBox(width: 4),
                    Text('Wishlist', style: textTheme.titleLarge),
                  ],
                ),
                const SizedBox(height: 10),
                ...favorites.map(
                  (medicine) => Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: MedicineRowTile(
                      medicine: medicine,
                      onTap: () => Navigator.pushNamed(
                        context,
                        RoutePaths.detail,
                        arguments: medicine,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

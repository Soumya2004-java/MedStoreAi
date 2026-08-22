import 'package:flutter/material.dart';

class AppBottomNav extends StatelessWidget {
  const AppBottomNav({
    super.key,
    required this.currentIndex,
    required this.onSelected,
  });

  final int currentIndex;
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      bottom: false,
      left: false,
      right: false,
      child: NavigationBar(
        height: 68,
        elevation: 0,
        selectedIndex: currentIndex,
        onDestinationSelected: onSelected,
        destinations: [
          const NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Home',
          ),
          const NavigationDestination(
            icon: Icon(Icons.medical_services_outlined),
            selectedIcon: Icon(Icons.medical_services),
            label: 'Doctor',
          ),
          const NavigationDestination(
            icon: Icon(Icons.storefront_outlined),
            selectedIcon: Icon(Icons.storefront),
            label: 'Store',
          ),
          const NavigationDestination(
            icon: Icon(Icons.monitor_heart_outlined),
            selectedIcon: Icon(Icons.monitor_heart),
            label: 'Health',
          ),
          NavigationDestination(
            icon: _MedinNavLogo(),
            selectedIcon: _MedinNavLogo(),
            label: 'Medin AI',
          ),
        ],
      ),
    );
  }
}

class _MedinNavLogo extends StatelessWidget {
  const _MedinNavLogo();

  @override
  Widget build(BuildContext context) => Image.asset(
    'assets/Images/9915d019-fcc6-4eca-824d-673349fbb8b3.png',
    width: 27,
    height: 27,
    fit: BoxFit.contain,
    semanticLabel: 'Medin AI',
  );
}

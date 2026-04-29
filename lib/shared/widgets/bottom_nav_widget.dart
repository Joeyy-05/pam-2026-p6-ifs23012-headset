// lib/shared/widgets/bottom_nav_widget.dart

import 'package:flutter/material.dart';
import '../../core/constants/route_constants.dart';

class BottomNavWidget extends StatelessWidget {
  const BottomNavWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final currentRoute = ModalRoute.of(context)?.settings.name;

    int currentIndex = 0;
    if (currentRoute == RouteConstants.headsets) {
      currentIndex = 1;
    } else if (currentRoute == RouteConstants.profile) {
      currentIndex = 2;
    }

    return NavigationBar(
      selectedIndex: currentIndex,
      onDestinationSelected: (index) {
        if (index == currentIndex) return;

        String route = RouteConstants.home;
        if (index == 1) route = RouteConstants.headsets;
        if (index == 2) route = RouteConstants.profile;

        Navigator.pushReplacementNamed(context, route);
      },
      destinations: const [
        NavigationDestination(
          icon: Icon(Icons.home_outlined),
          selectedIcon: Icon(Icons.home),
          label: 'Home',
        ),
        NavigationDestination(
          icon: Icon(Icons.headphones_outlined),
          selectedIcon: Icon(Icons.headphones),
          label: 'Headsets',
        ),
        NavigationDestination(
          icon: Icon(Icons.person_outline),
          selectedIcon: Icon(Icons.person),
          label: 'Profile',
        ),
      ],
    );
  }
}
// lib/core/router/app_router.dart

import 'package:flutter/material.dart';
import '../../features/home/home_screen.dart';
import '../../features/headsets/headsets_screen.dart';
import '../../features/headsets/headsets_detail_screen.dart';
import '../../features/profile/profile_screen.dart';
import '../constants/route_constants.dart';

class AppRouter {
  AppRouter._();

  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case RouteConstants.home:
        return MaterialPageRoute(
          settings: settings, // PENTING: Tambahkan ini
          builder: (_) => const HomeScreen(),
        );
      case RouteConstants.headsets:
        return MaterialPageRoute(
          settings: settings, // PENTING: Tambahkan ini
          builder: (_) => const HeadsetsScreen(),
        );
      case RouteConstants.headsetsDetail:
        final args = settings.arguments as Map<String, dynamic>?;
        final name = args?['name'] ?? 'Unknown';
        return MaterialPageRoute(
          settings: settings, // PENTING: Tambahkan ini
          builder: (_) => HeadsetsDetailScreen(headsetName: name),
        );
      case RouteConstants.profile:
        return MaterialPageRoute(
          settings: settings, // PENTING: Tambahkan ini
          builder: (_) => const ProfileScreen(),
        );
      default:
        return MaterialPageRoute(
          settings: settings,
          builder: (_) => Scaffold(
            appBar: AppBar(title: const Text('Error')),
            body: Center(child: Text('No route defined for ${settings.name}')),
          ),
        );
    }
  }
}
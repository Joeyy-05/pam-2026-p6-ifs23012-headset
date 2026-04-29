// lib/shared/widgets/top_app_bar_widget.dart

import 'package:flutter/material.dart';
import '../../core/constants/route_constants.dart';

class TopAppBarWidget extends StatelessWidget implements PreferredSizeWidget {
  const TopAppBarWidget({
    super.key,
    required this.title,
    this.showBackButton = false,
  });

  final String title;
  final bool showBackButton;

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: Text(title),
      centerTitle: true,
      leading: showBackButton
          ? IconButton(
        icon: const Icon(Icons.arrow_back),
        onPressed: () {
          // Perubahan: Mengarah kembali ke daftar headset
          Navigator.pushReplacementNamed(context, RouteConstants.headsets);
        },
      )
          : null,
      actions: [
        IconButton(
          icon: const Icon(Icons.light_mode_outlined),
          onPressed: () {
            // Logika ganti tema tetap sama
          },
        ),
      ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
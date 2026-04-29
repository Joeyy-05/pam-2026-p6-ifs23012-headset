// lib/features/headsets/headsets_screen.dart

import 'package:flutter/material.dart';
import '../../core/constants/route_constants.dart';
import '../../data/dummy_data.dart';
import '../../data/models/headset_model.dart';
import '../../shared/widgets/bottom_nav_widget.dart';
import '../../shared/widgets/top_app_bar_widget.dart';

class HeadsetsScreen extends StatelessWidget {
  const HeadsetsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Perubahan: Memanggil data headset
    final List<HeadsetModel> headsets = DummyData.getHeadsetsData();

    return Scaffold(
      appBar: const TopAppBarWidget(title: 'Daftar Headset'),
      body: ListView.builder(
        itemCount: headsets.length,
        itemBuilder: (context, index) {
          final headset = headsets[index];
          return ListTile(
            leading: Image.asset(headset.gambar, width: 50, errorBuilder: (context, error, stackTrace) => const Icon(Icons.headphones)),
            title: Text(headset.nama),
            subtitle: Text(headset.deskripsi, maxLines: 1, overflow: TextOverflow.ellipsis),
            onTap: () {
              // Perubahan: Menggunakan rute headset detail
              Navigator.pushNamed(
                context,
                RouteConstants.headsetsDetail,
                arguments: {'name': headset.nama},
              );
            },
          );
        },
      ),
      bottomNavigationBar: const BottomNavWidget(),
    );
  }
}
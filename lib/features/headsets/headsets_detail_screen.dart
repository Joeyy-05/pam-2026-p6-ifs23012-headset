// lib/features/headsets/headsets_detail_screen.dart

import 'package:flutter/material.dart';
import '../../data/dummy_data.dart';
import '../../data/models/headset_model.dart';
import '../../shared/widgets/top_app_bar_widget.dart';

class HeadsetsDetailScreen extends StatelessWidget {
  const HeadsetsDetailScreen({super.key, required this.headsetName});

  final String headsetName;

  @override
  Widget build(BuildContext context) {
    // Perubahan: Mencari data berdasarkan nama dari model Headset
    final HeadsetModel headset = DummyData.getHeadsetsData().firstWhere(
          (element) => element.nama == headsetName,
    );

    return Scaffold(
      appBar: TopAppBarWidget(title: headset.nama, showBackButton: true),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Image.asset(headset.gambar, fit: BoxFit.cover),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Deskripsi', style: Theme.of(context).textTheme.titleLarge),
                  const SizedBox(height: 8),
                  Text(headset.deskripsi),
                  const SizedBox(height: 16),
                  // Perubahan: Properti kelebihan
                  Text('Kelebihan', style: Theme.of(context).textTheme.titleLarge),
                  const SizedBox(height: 8),
                  Text(headset.kelebihan),
                  const SizedBox(height: 16),
                  // Perubahan: Properti kekurangan
                  Text('Kekurangan', style: Theme.of(context).textTheme.titleLarge),
                  const SizedBox(height: 8),
                  Text(headset.kekurangan),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
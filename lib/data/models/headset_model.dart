// lib/data/models/headset_model.dart

class HeadsetModel {
  const HeadsetModel({
    required this.nama,
    required this.gambar,
    required this.deskripsi,
    required this.kelebihan,
    required this.kekurangan,
  });

  final String nama;
  final String gambar;
  final String deskripsi;
  final String kelebihan;
  final String kekurangan;

  HeadsetModel copyWith({
    String? nama,
    String? gambar,
    String? deskripsi,
    String? kelebihan,
    String? kekurangan,
  }) {
    return HeadsetModel(
      nama: nama ?? this.nama,
      gambar: gambar ?? this.gambar,
      deskripsi: deskripsi ?? this.deskripsi,
      kelebihan: kelebihan ?? this.kelebihan,
      kekurangan: kekurangan ?? this.kekurangan,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
          other is HeadsetModel && runtimeType == other.runtimeType && nama == other.nama;

  @override
  int get hashCode => nama.hashCode;

  @override
  String toString() => 'HeadsetModel(nama: $nama)';
}
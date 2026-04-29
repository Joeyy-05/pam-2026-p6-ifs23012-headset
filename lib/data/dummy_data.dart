// lib/data/dummy_data.dart

import 'models/headset_model.dart';

/// Kelas untuk menyimpan data statis (dummy)
/// Menggunakan static method agar tidak perlu instansiasi
class DummyData {
  DummyData._();

  static List<HeadsetModel> getHeadsetsData() {
    return const [
      HeadsetModel(
        nama: 'Apple AirPods Pro 3',
        gambar: 'assets/images/img_airpods_pro_3.jpg',
        deskripsi: 'Generasi terbaru TWS dari Apple dengan fitur Active Noise Cancellation dan Spatial Audio yang ditingkatkan.',
        kelebihan: 'Integrasi ekosistem Apple sangat mulus, ANC luar biasa, kualitas mikrofon jernih.',
        kekurangan: 'Harga premium, fitur optimal hanya dapat dirasakan pada perangkat iOS.',
      ),
      HeadsetModel(
        nama: 'EarFun Air Pro 4',
        gambar: 'assets/images/img_earfun_air_pro_4.jpg',
        deskripsi: 'TWS budget-friendly yang menawarkan fitur premium seperti ANC dan baterai tahan lama.',
        kelebihan: 'Value for money sangat baik, kualitas suara solid di kelasnya.',
        kekurangan: 'Material build terasa kurang premium, kustomisasi pada aplikasi bawaan standar.',
      ),
      HeadsetModel(
        nama: 'Huawei FreeBuds Pro 4',
        gambar: 'assets/images/img_huawei_freebuds_pro_4.jpg',
        deskripsi: 'Earbud nirkabel flagship dari Huawei dengan teknologi Intelligent Dynamic ANC.',
        kelebihan: 'Konektivitas dual-device yang lancar, dukungan kualitas audio Hi-Res.',
        kekurangan: 'Dukungan aplikasi agak terbatas pada beberapa platform non-Huawei.',
      ),
      HeadsetModel(
        nama: 'Samsung Galaxy Buds 3 FE',
        gambar: 'assets/images/img_samsung_buds_3_fe.jpg',
        deskripsi: 'Versi Fan Edition dari Galaxy Buds dengan desain ergonomis dan suara seimbang.',
        kelebihan: 'Nyaman dipakai dalam waktu lama, harga lebih terjangkau, integrasi ekosistem Samsung.',
        kekurangan: 'Tidak memiliki beberapa fitur audio spasial premium dari seri Pro.',
      ),
      HeadsetModel(
        nama: 'Samsung Galaxy Buds 3 Pro',
        gambar: 'assets/images/img_samsung_galaxy_buds_3_pro.jpg',
        deskripsi: 'TWS kasta tertinggi Samsung yang mendukung audio 24-bit Hi-Fi dan 360 Audio.',
        kelebihan: 'Kualitas suara luar biasa tajam, ANC adaptif sangat cerdas dan responsif.',
        kekurangan: 'Bentuk desain baru mungkin tidak langsung pas untuk semua bentuk telinga.',
      ),
      HeadsetModel(
        nama: 'Sennheiser MTW 4',
        gambar: 'assets/images/img_sennheiser_mtw_4.jpg',
        deskripsi: 'Earbud audiophile dengan fokus utama pada kualitas reproduksi suara yang sangat akurat.',
        kelebihan: 'Kualitas audio kelas atas, dukungan codec aptX Lossless terbaru.',
        kekurangan: 'Ukuran wadah pengisi daya dan earbud cukup tebal, harga sangat premium.',
      ),
      HeadsetModel(
        nama: 'Sony LinkBuds Fit',
        gambar: 'assets/images/img_sony_linkbuds_fit.jpg',
        deskripsi: 'TWS inovatif dari Sony yang didesain khusus untuk gaya hidup aktif dan olahraga.',
        kelebihan: 'Sangat aman di telinga saat bergerak ekstrem, mode transparansi sangat natural.',
        kekurangan: 'Kapasitas baterai sedikit lebih kecil dibandingkan model standar Sony.',
      ),
      HeadsetModel(
        nama: 'Sony WF-1000XM5',
        gambar: 'assets/images/img_sony_wf_1000xm5.jpg',
        deskripsi: 'TWS flagship Sony dengan prosesor V2 baru untuk peredaman bising terbaik di industri.',
        kelebihan: 'ANC luar biasa senyap, ukuran jauh lebih kecil dan ringan dari generasi sebelumnya.',
        kekurangan: 'Eartips busa bawaan membutuhkan perawatan ekstra agar tidak cepat rusak.',
      ),
      HeadsetModel(
        nama: 'Sony WF-1000XM6',
        gambar: 'assets/images/img_sony_wf_1000xm6.jpg',
        deskripsi: 'Generasi penyempurnaan dari seri XM5 dengan peningkatan pada daya tahan baterai.',
        kelebihan: 'Desain lebih ergonomis, performa mikrofon saat kondisi berangin jauh lebih baik.',
        kekurangan: 'Lompatan inovasi fitur dari seri XM5 tidak terlalu signifikan.',
      ),
      HeadsetModel(
        nama: 'SoundPEATS H3',
        gambar: 'assets/images/img_soundpeats_h3.jpg',
        deskripsi: 'TWS terjangkau dengan dual driver hybrid untuk menghasilkan vokal jernih dan bass dalam.',
        kelebihan: 'Kualitas audio sangat mengesankan di rentang harganya, koneksi stabil.',
        kekurangan: 'Fitur ANC hanya standar, desain case tergolong biasa saja tanpa wireless charging.',
      ),
    ];
  }
}
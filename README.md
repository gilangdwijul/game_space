# GameSpace

GameSpace adalah aplikasi katalog game berbasis Flutter yang dirancang untuk membantu pengguna menjelajahi daftar game, melihat kategori, dan membaca informasi ringkas setiap game melalui antarmuka bertema gelap dengan aksen ungu.

> **Status proyek:** Prototipe / aplikasi demonstrasi. Data game masih berupa data dummy lokal dan belum terhubung ke API atau database eksternal.

## Fitur

- **Home:** menampilkan sapaan, banner game unggulan, kategori, dan game populer.
- **Explore:** menampilkan katalog game beserta gambar, genre, rating, dan deskripsi singkat.
- **Detail Game:** menampilkan banner, genre, rating, label usia, pengembang, deskripsi, dan gambar cuplikan.
- **Favorit sementara:** ikon favorit dapat diubah selama halaman detail masih aktif, tetapi statusnya belum disimpan secara permanen.
- **Navigasi antarhalaman:** pengguna dapat berpindah dari Home ke Explore atau Detail Game.
- **Tema gelap:** latar biru kehitaman, kartu gelap, dan aksen ungu.

## Teknologi

- Flutter
- Bahasa pemrograman Dart
- Android Studio
- Material Design
- Aset gambar lokal

## Struktur Proyek

```text
gamespace/
├── android/                      # Konfigurasi platform Android
├── assets/
│   └── images/                   # Gambar yang digunakan aplikasi
├── lib/
│   ├── main.dart                 # Entry point dan tema aplikasi
│   ├── data/
│   │   └── game_data.dart        # Data dummy game dan kategori
│   └── pages/
│       ├── home_page.dart        # Halaman utama
│       ├── game_list_page.dart   # Halaman katalog / Explore
│       └── game_detail_page.dart # Halaman detail game
├── pubspec.yaml                  # Konfigurasi dependensi dan aset
└── README.md
```

## Persyaratan

Pastikan perangkat pengembangan sudah memiliki:

1. Flutter SDK yang terpasang dan dapat diakses dari terminal.
2. Android Studio.
3. Android SDK serta Android Emulator, atau perangkat Android fisik.
4. Plugin Flutter dan Dart di Android Studio.
5. Versi Flutter/Dart yang sesuai dengan batas SDK pada `pubspec.yaml`.

Periksa instalasi dengan:

```bash
flutter --version
flutter doctor
```

## Menjalankan Proyek

### 1. Buka proyek

Buka folder proyek `gamespace` di Android Studio. Pastikan folder tersebut berisi `pubspec.yaml` dan folder `android/`.

### 2. Periksa aset gambar

Pastikan gambar yang digunakan kode tersedia di `assets/images/` dengan nama file yang tepat:

```text
featured_game.jpg
game_action.jpg
game_adventure.jpg
game_rpg.jpg
game_sports.jpg
game_racing.jpg
game_strategy.jpg
detail_banner.jpg
```

Nama dan ekstensi harus sama dengan jalur yang dirujuk kode. Jika menggunakan gambar sendiri, pastikan file tersebut merupakan gambar yang valid dan letakkan di folder tersebut.

### 3. Ambil dependensi

Dari terminal pada direktori utama proyek, jalankan:

```bash
flutter pub get
```

### 4. Periksa kode

```bash
flutter analyze
```

Selesaikan error yang dilaporkan sebelum melanjutkan.

### 5. Jalankan di emulator atau perangkat

Nyalakan emulator Android atau sambungkan perangkat yang mengaktifkan USB debugging. Lalu jalankan:

```bash
flutter devices
flutter run
```

## Membuat APK

Untuk membuat APK release, jalankan dari direktori utama proyek:

```bash
flutter build apk --release
```

Jika proses berhasil, hasil APK umumnya tersedia di:

```text
build/app/outputs/flutter-apk/app-release.apk
```

## Data Dummy

Data game dan kategori disimpan secara lokal di `lib/data/game_data.dart`. Contoh data meliputi nama game, genre, rating, deskripsi, pengembang, label usia, dan jalur gambar. Halaman Home, Explore, dan Detail menggunakan data tersebut.

Data ini dibuat untuk kebutuhan demonstrasi dan pengembangan antarmuka. Data belum diperoleh dari API, backend, atau database eksternal. Rating, deskripsi, nama pengembang, dan label usia adalah data contoh, bukan klaim resmi mengenai produk game nyata.

## Batasan Saat Ini

- Data katalog masih statis dan ditulis langsung dalam kode.
- Fitur favorit belum disimpan secara permanen.
- Tombol informasi game hanya menampilkan pesan demonstrasi; aplikasi belum menjalankan atau mengunduh game.
- Belum ada autentikasi pengguna, backend, atau sinkronisasi data.
- Aset gambar harus tersedia secara lokal sesuai jalur pada kode.

## Pengembangan Berikutnya

Beberapa pengembangan yang dapat dipertimbangkan:

- Menambahkan pencarian dan filter berdasarkan genre.
- Menyimpan favorit secara lokal menggunakan shared preferences atau database lokal.
- Mengambil katalog dari REST API.
- Menambahkan halaman profil dan pengaturan.
- Menambahkan pengujian widget untuk halaman utama, katalog, dan detail.

## Lisensi

Belum ada lisensi khusus yang ditetapkan untuk proyek ini. Jika proyek akan dipublikasikan atau digunakan oleh orang lain, tentukan lisensi yang sesuai dan pastikan kamu memiliki hak untuk mendistribusikan semua aset gambar yang digunakan.

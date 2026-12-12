# GameSpace 2.0

<p align="center">
  <strong>Aplikasi Katalog dan Eksplorasi Game Berbasis Flutter</strong>
</p>

<p align="center">
  Temukan, jelajahi, dan simpan game favoritmu dalam satu aplikasi.
</p>

---

## Tentang Proyek

**GameSpace 2.0** adalah aplikasi mobile berbasis Flutter yang dikembangkan untuk memudahkan pengguna dalam menemukan dan menjelajahi berbagai permainan PC dan browser. Aplikasi ini menggunakan **FreeToGame API** sebagai sumber data sehingga informasi game dapat ditampilkan secara dinamis.

GameSpace dirancang dengan tampilan modern bertema gelap (*dark theme*) dan aksen ungu. Selain menyediakan katalog permainan, aplikasi ini dilengkapi dengan autentikasi pengguna, pencarian, filter kategori, detail permainan, daftar favorit, serta riwayat game.

Proyek ini dikembangkan menggunakan Flutter dan Dart dengan penyimpanan lokal untuk mengelola akun serta data pengguna.

## Fitur Utama

### 1. Autentikasi Pengguna
- Registrasi akun baru.
- Login menggunakan username dan password.
- Validasi data ketika registrasi dan login.
- Penyimpanan sesi login agar pengguna tidak perlu login kembali setiap membuka aplikasi.
- Logout melalui halaman profil.

### 2. Katalog Game
- Menampilkan daftar game dari FreeToGame API.
- Menampilkan game unggulan dan game populer.
- Menyediakan informasi dasar setiap permainan.
- Menampilkan gambar thumbnail game.

### 3. Pencarian dan Filter
- Pencarian game berdasarkan nama.
- Filter berdasarkan genre atau kategori.
- Filter berdasarkan platform.
- Pengurutan daftar game berdasarkan nama dan tanggal rilis.

### 4. Detail Game
Menampilkan informasi permainan secara lebih lengkap, meliputi:
- Nama permainan.
- Gambar atau thumbnail.
- Deskripsi singkat.
- Genre.
- Platform.
- Developer.
- Publisher.
- Tanggal rilis.

### 5. My Favorites
- Menambahkan game ke daftar favorit.
- Menghapus game dari daftar favorit.
- Menampilkan seluruh game yang telah disimpan.
- Menyimpan data favorit secara lokal berdasarkan akun pengguna.

### 6. Game History
- Mencatat game yang pernah dibuka.
- Menampilkan riwayat permainan.
- Menghapus riwayat permainan.
- Memisahkan riwayat berdasarkan akun pengguna.

### 7. User Profile
- Menampilkan informasi akun pengguna.
- Menampilkan username dan identitas pengguna.
- Menyediakan fitur logout.

## Teknologi yang Digunakan

| Teknologi | Kegunaan |
|---|---|
| Flutter | Framework pengembangan aplikasi mobile |
| Dart | Bahasa pemrograman |
| FreeToGame API | Sumber data katalog permainan |
| HTTP | Komunikasi dengan REST API |
| SharedPreferences | Penyimpanan data lokal dan sesi pengguna |
| Crypto | Hashing password menggunakan SHA-256 |
| Material Design | Komponen dan antarmuka aplikasi |
| Android Studio | Lingkungan pengembangan |

## Sumber Data API

GameSpace menggunakan layanan **FreeToGame API** untuk memperoleh informasi permainan.

- Website: https://www.freetogame.com/
- API: https://www.freetogame.com/api

Endpoint utama yang digunakan:

| Endpoint | Fungsi |
|---|---|
| `GET /games` | Mengambil daftar game |
| `GET /game?id={game_id}` | Mengambil detail game |
| `GET /games?category={category}` | Mengambil game berdasarkan kategori |
| `GET /games?platform={platform}` | Mengambil game berdasarkan platform |

Data game diperoleh melalui permintaan HTTP dan kemudian diproses menjadi objek model agar dapat digunakan oleh komponen aplikasi.

## Struktur Proyek

Struktur utama direktori aplikasi:

```text
game_space/
│
├── android/
├── assets/
│   └── images/
│
├── lib/
│   ├── main.dart
│   │
│   ├── models/
│   │   └── game_model.dart
│   │
│   ├── services/
│   │   ├── auth_service.dart
│   │   ├── game_api_service.dart
│   │   ├── favorite_service.dart
│   │   └── history_service.dart
│   │
│   └── pages/
│       ├── login_page.dart
│       ├── register_page.dart
│       ├── home_page.dart
│       ├── game_list_page.dart
│       ├── game_detail_page.dart
│       ├── favorite_page.dart
│       ├── history_page.dart
│       └── profile_page.dart
│
├── pubspec.yaml
├── pubspec.lock
└── README.md
```

## Persyaratan Sistem

Sebelum menjalankan proyek, pastikan perangkat pengembangan telah memiliki:

- Flutter SDK.
- Dart SDK yang sesuai dengan konfigurasi proyek.
- Android Studio atau Visual Studio Code.
- Android SDK.
- Android Emulator atau perangkat Android fisik.
- Koneksi internet untuk mengambil data dari API.

## Instalasi dan Menjalankan Aplikasi

### 1. Clone Repository

```bash
git clone https://github.com/gilangdwijul/game_space.git
```

### 2. Masuk ke Direktori Proyek

```bash
cd game_space
```

### 3. Instal Dependensi

```bash
flutter pub get
```

### 4. Periksa Konfigurasi Flutter

```bash
flutter doctor
```

### 5. Periksa Kode

```bash
flutter analyze
```

### 6. Jalankan Aplikasi

Pastikan emulator Android telah aktif atau perangkat Android telah terhubung, kemudian jalankan:

```bash
flutter devices
flutter run
```

## Membuat APK

Untuk membangun aplikasi dalam format APK release, jalankan:

```bash
flutter build apk --release
```

Jika proses berhasil, file APK dapat ditemukan pada direktori:

```text
build/app/outputs/flutter-apk/app-release.apk
```

## Pengelolaan Data Pengguna

GameSpace menggunakan SharedPreferences sebagai media penyimpanan lokal.

Data yang dikelola meliputi:
- Informasi akun pengguna.
- Sesi login.
- Daftar game favorit.
- Riwayat permainan.

Setiap akun memiliki penyimpanan favorit dan riwayat tersendiri sehingga data antar pengguna dapat dipisahkan pada perangkat yang sama.

Password pengguna disimpan dalam bentuk hash SHA-256 dengan salt. Implementasi autentikasi ini ditujukan untuk kebutuhan demonstrasi dan pembelajaran, bukan sebagai sistem autentikasi produksi.

**Catatan:** Data akun, favorit, dan riwayat disimpan secara lokal. Aplikasi belum menggunakan backend untuk sinkronisasi data antarperangkat.

## Batasan Proyek

Beberapa batasan implementasi GameSpace 2.0 saat ini:

- Membutuhkan koneksi internet untuk mengambil data game dari FreeToGame API.
- Penyimpanan akun dan data pengguna masih menggunakan penyimpanan lokal.
- Data pengguna tidak disinkronkan melalui server atau cloud.
- Aplikasi berfungsi sebagai katalog dan sumber informasi permainan, bukan sebagai platform untuk menjalankan atau mengunduh game secara langsung.
- Informasi permainan bergantung pada ketersediaan data dari API.

## Pengembangan Selanjutnya

Pengembangan berikutnya dapat mencakup integrasi backend dan database cloud, sinkronisasi akun antarperangkat, peningkatan keamanan autentikasi, pengujian otomatis, serta penyempurnaan pengalaman pengguna.

## Lisensi dan Atribusi

Proyek ini dikembangkan untuk tujuan pembelajaran dan pengembangan aplikasi mobile.

Data permainan diperoleh melalui FreeToGame API. Seluruh informasi dan hak atas game yang ditampilkan tetap menjadi milik pengembang atau pemegang hak masing-masing.

Pastikan ketentuan penggunaan layanan API dan hak distribusi aset visual dipatuhi sebelum mendistribusikan aplikasi secara luas.

---

**Dikembangkan menggunakan Flutter dan Dart.**

Repository: https://github.com/gilangdwijul/game_space
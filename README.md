# Cuaca Malang

Aplikasi mobile berbasis Flutter yang menampilkan informasi prakiraan cuaca wilayah Lowokwaru, Kota Malang, menggunakan data dari API Badan Meteorologi, Klimatologi, dan Geofisika (BMKG).

## Deskripsi Aplikasi

Cuaca Malang merupakan aplikasi mobile yang dikembangkan untuk membantu pengguna memperoleh informasi kondisi dan prakiraan cuaca di wilayah Lowokwaru, Kota Malang. Aplikasi ini menggunakan API BMKG untuk mengambil data cuaca secara dinamis dan menampilkannya melalui antarmuka yang informatif.

Pada pengembangan UAS Mobile Programming, aplikasi ini dikembangkan lebih lanjut dengan menambahkan halaman Prakiraan Cuaca 3 Hari yang terintegrasi dengan halaman utama. Penambahan fitur tersebut memungkinkan pengguna melihat perkiraan kondisi cuaca untuk beberapa hari ke depan.

## Fitur Utama

- Menampilkan informasi cuaca dan suhu berdasarkan data BMKG.
- Menampilkan prakiraan cuaca berdasarkan waktu.
- Menampilkan kelembapan udara, kecepatan angin, arah angin beserta derajatnya, tutupan awan, dan jarak pandang.
- Menyesuaikan tampilan latar belakang berdasarkan waktu dan kondisi cuaca.
- Menyediakan fitur penyegaran untuk memperbarui data cuaca.
- Menampilkan informasi lokasi melalui halaman peta.
- Menampilkan indikator loading dan penanganan error ketika pengambilan data mengalami kendala.

## Fitur Baru UAS: Prakiraan Cuaca 3 Hari

Fitur ini merupakan pengembangan baru pada tahap UAS yang terintegrasi dengan halaman utama aplikasi.

Fitur Prakiraan Cuaca 3 Hari memiliki kemampuan:

- Menampilkan prakiraan cuaca untuk tiga hari ke depan berdasarkan data yang tersedia dari API BMKG.
- Mengelompokkan data prakiraan berdasarkan tanggal.
- Menampilkan informasi waktu, ikon cuaca, deskripsi kondisi cuaca, dan suhu.
- Menggunakan FutureBuilder untuk menangani proses pengambilan data secara asynchronous.
- Menampilkan kondisi loading, data berhasil dimuat, dan error.
- Menyediakan fitur refresh untuk mengambil kembali data prakiraan cuaca.

Pengguna dapat membuka halaman ini melalui menu Prakiraan 3 Hari pada halaman utama aplikasi.

## Teknologi dan Package

- **Flutter** — framework pengembangan aplikasi mobile.
- **Dart** — bahasa pemrograman yang digunakan.
- **BMKG Weather API** — sumber data prakiraan cuaca.
- **http** — package untuk melakukan permintaan HTTP ke API.
- **flutter_map** — package untuk menampilkan peta.
- **latlong2** — package untuk pengolahan koordinat geografis.

## Struktur Folder

```text
lib/
├── main.dart
├── models/
│   └── weather_model.dart
├── screens/
│   ├── home_screen.dart
│   ├── map_screen.dart
│   └── forecast_screen.dart
└── services/
    └── weather_service.dart
```

## Persyaratan

Sebelum menjalankan aplikasi, pastikan perangkat pengembangan telah memiliki:

- Flutter SDK.
- Dart SDK yang sesuai dengan Flutter SDK.
- Android SDK untuk menjalankan aplikasi Android.
- Visual Studio Code atau editor kode lainnya.
- Koneksi internet untuk mengambil data prakiraan cuaca dari API BMKG.

## Cara Menjalankan Aplikasi

1. Clone repository ini atau unduh source code dari GitHub.
2. Buka folder project menggunakan Visual Studio Code.
3. Buka terminal pada folder utama project.
4. Jalankan perintah berikut untuk mengunduh package yang dibutuhkan:

   ```bash
   flutter pub get
   ```

5. Pastikan perangkat Android atau emulator sudah terhubung.
6. Periksa perangkat yang tersedia dengan perintah:

   ```bash
   flutter devices
   ```

7. Jalankan aplikasi menggunakan perintah:

   ```bash
   flutter run
   ```

## Sumber Data

Data prakiraan cuaca diperoleh melalui API BMKG:

https://api.bmkg.go.id/publik/prakiraan-cuaca?adm4=35.73.05.1011

Informasi cuaca yang ditampilkan bergantung pada ketersediaan dan respons API BMKG.
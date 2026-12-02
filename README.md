# Ditonton

Aplikasi katalog film dan serial TV yang memakai data dari [TMDB](https://www.themoviedb.org/). Dibuat untuk submission kelas Menjadi Flutter Developer Expert di Dicoding.

## Fitur

**Movie**
- Daftar Now Playing, Popular, dan Top Rated
- Detail film beserta rekomendasi
- Pencarian film
- Watchlist yang tersimpan di database lokal

**TV Series**
- Daftar On The Air, Popular, dan Top Rated, masing-masing dengan halaman See More
- Detail serial: poster, judul, genre, rating, sinopsis, daftar season, dan rekomendasi
- Daftar episode per season
- Pencarian serial TV
- Watchlist TV yang tersimpan di database lokal

## Arsitektur

Project memakai clean architecture dengan tiga layer:

```
lib/
├── common/        konstanta, failure, state, route observer
├── data/          data source (remote & SQLite), model, implementasi repository
├── domain/        entity, kontrak repository, use case
└── presentation/  halaman, widget, dan provider Riverpod
```

- State management: `flutter_riverpod` dengan code generation (`@riverpod`, jalankan `dart run build_runner build` setelah mengubah provider)
- Dependency injection: provider Riverpod (lihat `lib/injection.dart`)
- Penyimpanan lokal: `sqflite`, skema database versi 2 dengan migrasi untuk tabel watchlist TV
- Error handling: `dartz` (`Either<Failure, T>`)

## Menjalankan aplikasi

Membutuhkan Flutter 3.50 atau lebih baru.

```bash
flutter pub get
flutter run
```

## Testing

Unit test dan widget test:

```bash
flutter test
```

Laporan coverage (butuh `lcov`):

```bash
flutter test --coverage
genhtml coverage/lcov.info -o coverage/html
```

Atau jalankan `./test.sh` yang sudah menggabungkan kedua langkah di atas.

Integration test berjalan di emulator atau simulator dan memanggil API TMDB, jadi butuh koneksi internet:

```bash
flutter test integration_test
```

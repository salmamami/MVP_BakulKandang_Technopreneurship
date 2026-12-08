# Bakul Kandang

Bakul Kandang adalah aplikasi Flutter yang membantu calon pembeli mencari ternak, melihat informasi listing, dan merencanakan serah terima.

## Anggota Tim dan Kartu Sprint Backlog

| Nama Anggota | Kartu Sprint Backlog | Branch Git |
| --- | --- | --- |
| Salma Amirah Balqis | Katalog, pencarian, dan detail ternak | `feat/salma` |
| Ahmad Dwi Tama Saputra | Checkout, rencana serah terima, dan dokumentasi uji | `feat/tama` |
| Galih Hadyan Aryasatya | Belum ditentukan | Belum ditentukan |

## Bentuk MVP dan Asumsi Produk

- **Asumsi paling berisiko:** Calon pembeli tertarik mencari dan memesan ternak jika informasi utama pada listing—seperti harga, bobot, usia, profil peternak, dan status verifikasi—jelas dan transparan.
- **Bentuk MVP:** MVP fungsional satu alur utama, dari mencari ternak dan melihat detail sampai merencanakan serah terima dan melihat estimasi DP.
- **Alasan:** Alur ini memungkinkan tim menguji pengalaman pencarian dan perencanaan serah terima secara langsung, bukan hanya melalui prototipe klik statis.

## Alur Aplikasi Saat Ini

### Pembeli — Alur Utama MVP

1. Membuka aplikasi sebagai tamu atau masuk/mendaftar sebagai pembeli.
2. Mencari, memfilter, dan mengurutkan ternak di beranda.
3. Membuka detail untuk melihat informasi ternak dan peternak.
4. Memilih metode serah terima (diantar atau jemput), lalu mengatur alamat jika diantar dan memilih jadwal.
5. Melihat ringkasan harga dan estimasi DP. Pembayaran belum tersedia dan pesanan belum dibuat.

### Peternak — Fitur yang Tersedia

- Masuk dengan akun yang sudah memiliki peran peternak, lalu melihat dashboard dan listing miliknya.
- Pendaftaran peternak mandiri, tambah/ubah listing, pengelolaan pesanan, dan konfirmasi transaksi belum tersedia.

## Cara Menjalankan MVP

Pastikan Flutter SDK dan Google Chrome sudah tersedia. Dari folder proyek, jalankan:

```bash
flutter pub get
```

Salin `firebase_config.example.json` menjadi `firebase_config.json`, isi konfigurasi Firebase dari pengelola proyek, lalu jalankan:

```bash
flutter run -d chrome --dart-define-from-file=firebase_config.json
```

`firebase_config.json` diabaikan Git dan tidak boleh diunggah ke repositori.

Tautan MVP jika sudah diterbitkan: **[isi tautan di sini]**

## Definition of Done (DoD) Tim

Sebuah kartu dinyatakan **Done** setelah:

- Kriteria penerimaan kartu terpenuhi dan perubahan berjalan tanpa error pada alur yang dikerjakan.
- Perubahan dibuat di branch anggota yang mengerjakan kartu, dengan commit kecil dan pesan yang jelas.
- Pull Request ke `main` mendapat minimal satu komentar review dari anggota lain sebelum digabung.
- Tidak ada kredensial rahasia atau data pribadi di dalam file maupun riwayat commit.
- Alur utama sudah dicoba di perangkat atau browser lain.

## Catatan Uji Pengguna

Uji dengan sedikitnya tiga orang di luar tim. Berikan tugas tanpa membantu pengguna, lalu catat hasil dan hambatan yang terlihat.

| Pengguna | Tugas | Berhasil? | Hambatan yang Terlihat | Perbaikan yang Direncanakan |
| --- | --- | --- | --- | --- |
| P1 | Cari ternak, buka detail, lalu pilih cara dan jadwal serah terima | [Ya/Tidak] | [Isi setelah uji] | [Isi setelah uji] |
| P2 | Cari ternak, buka detail, lalu pilih cara dan jadwal serah terima | [Ya/Tidak] | [Isi setelah uji] | [Isi setelah uji] |
| P3 | Cari ternak, buka detail, lalu pilih cara dan jadwal serah terima | [Ya/Tidak] | [Isi setelah uji] | [Isi setelah uji] |

## Hal yang Sengaja Belum Dibuat

| Fitur | Alasan |
| --- | --- |
| Unggah dan verifikasi dokumen kesehatan ternak | Sprint ini berfokus pada pencarian ternak dan rencana serah terima. |
| Pembayaran otomatis dan transaksi penuh | Halaman estimasi DP belum memproses pembayaran atau membuat pesanan baru. |
| Pendaftaran peternak dan manajemen listing | Akun peternak saat ini hanya dapat melihat dashboard dan listing yang tersedia. |

## Tautan Proyek dan Dokumentasi

- **Repositori GitHub:** [MVP_BakulKandang_Technopreneurship](https://github.com/salmamami/MVP_BakulKandang_Technopreneurship)
- **Papan kerja:** [Papan Sprint Bakul Kandang](https://app.notion.com/p/Papan-Sprint-42f5f225a95480e6a22aeab4641780c3?source=copy_link)
- **Dokumentasi visual:** Belum dilampirkan. Tambahkan rekaman layar atau tiga tangkapan layar alur utama (Beranda, Detail Ternak, dan Checkout) setelah tersedia.

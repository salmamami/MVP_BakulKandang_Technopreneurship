# Bakul Kandang

**Bakul Kandang** adalah platform katalog digital yang memudahkan pembeli mencari dan memesan hewan ternak siap kirim langsung dari peternak lokal terverifikasi dengan informasi bobot, usia, serta jaminan kesehatan yang transparan.

> **Catatan Aplikasi (`bakul_kandang_app`):** Proyek aplikasi Flutter dikembangkan pada *branch* `app-bakul-kandang`.

---

## 👥 Anggota Tim & Pembagian Kartu Sprint Backlog

| No | Nama Anggota | NPM | Kartu yang Dikerjakan | Branch Git |
| :--- | :--- | :--- | :--- | :--- |
| 1 | Salma Amirah Balqis | 2405040020 |  |  |
| 2 | Ahmad Dwi Tama Saputra | 2405040030 |  | 'app-bakul-kandang' |
| 3 | Galih Hadyan Aryasatya | 2405040033 |  |  |

---

## 🎯 Asumsi Paling Berisiko & Bentuk MVP

- **Asumsi Paling Berisiko:** Pembeli mau memilih dan memesan hewan ternak secara daring jika disajikan informasi bobot hidup, usia gigi, status vaksinasi/bebas PMK, serta profil kandang yang transparan.
- **Bentuk MVP yang Dipilih:** Prototipe klik (*Clickable Prototype*) berbasis Google Stitch.
- **Alasan Pemilihan:** Tim memilih bentuk prototipe klik karena paling cepat dan hemat biaya untuk memvalidasi apakah kelengkapan informasi ternak dan sertifikasi kandang pada katalog sudah cukup meyakinkan calon pembeli, tanpa perlu membangun sistem transaksi pembayaran dan logistik pengiriman terlebih dahulu.

---

## ✅ Definition of Done (DoD) Tim

Sebuah kartu *Sprint Backlog* baru dinyatakan **Done** dan boleh dipindahkan ke kolom *Done* apabila memenuhi seluruh kriteria berikut:

- [ ] Pekerjaan dikerjakan pada *branch* terpisah sesuai kartu masing-masing.
- [ ] Riwayat *commit* rapi, bertahap, dan mencantumkan deskripsi perubahan beserta nama kartu.
- [ ] Tidak terdapat *API key*, kata sandi, *token*, maupun data pribadi di dalam file maupun riwayat *commit*.
- [ ] Sudah membuka *Pull Request* ke `main` dan mendapat minimal 1 komentar *review* dari anggota tim lain.
- [ ] Alur utama berjalan baik saat dibuka di perangkat atau *browser* berbeda.

---

## 🧪 Tabel Catatan Uji Pengguna

Pengujian dilakukan kepada minimal **3 pengguna di luar tim** tanpa diberikan bantuan selama mencoba tugas yang diberikan:

| Pengguna | Tugas | Berhasil? | Hambatan yang Terlihat | Perbaikan yang Direncanakan |
| :--- | :--- | :--- | :--- | :--- |
| **P1** ([Inisial/Nama]) | Cari satu ternak siap kirim dan cek detail kandangnya | Ya / Tidak | [Catat bagian di mana pengguna ragu/bingung] | [Catat rencana perbaikan UI/alur] |
| **P2** ([Inisial/Nama]) | Cari satu ternak siap kirim dan cek detail kandangnya | Ya / Tidak | [Catat bagian di mana pengguna ragu/bingung] | [Catat rencana perbaikan UI/alur] |
| **P3** ([Inisial/Nama]) | Cari satu ternak siap kirim dan cek detail kandangnya | Ya / Tidak | [Catat bagian di mana pengguna ragu/bingung] | [Catat rencana perbaikan UI/alur] |

---

## 🚧 Hal yang Sengaja Belum Dibuat & Alasannya

| Fitur / Bagian | Alasan Belum Dibuat pada Tahap MVP |
| :--- | :--- |
| **Integrasi Pembayaran Online (*Payment Gateway*)** | Fokus MVP saat ini adalah menguji minat dan kepercayaan pembeli terhadap katalog ternak, bukan memproses transaksi finansial. |
| **Pelacakan Armada Kirim *Real-Time*** | Membutuhkan integrasi GPS dan sistem mitra logistik yang kompleks serta di luar cakupan pengujian asumsi utama minggu ini. |
| **Sistem Login & Manajemen Stok Peternak** | Data katalog sementara menggunakan data sampel terkurasi agar tim dapat berfokus pada validasi alur utama pembeli. |

---

## 📋 Tautan Papan Kerja & Repositori

- **Repositori GitHub:** https://github.com/salmamami/MVP_BakulKandang_Technopreneurship
- **Link Prototype:** https://www.figma.com/proto/CEoLPSKj7CgHa04YgjVbSP/Untitled?node-id=2001-4&t=111GVgcYsP198le0-1&scaling=min-zoom&content-scaling=fixed&page-id=2001%3A3&starting-point-node-id=2001%3A4
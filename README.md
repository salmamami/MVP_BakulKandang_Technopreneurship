# 🐄 Bakul Kandang

**Bakul Kandang** adalah platform katalog digital yang memudahkan pembeli mencari dan memesan hewan ternak siap kirim langsung dari peternak lokal terverifikasi dengan informasi bobot, usia, serta jaminan kesehatan yang transparan.

---

## 👥 Anggota Tim & Pembagian Kartu Sprint Backlog

| No | Nama Anggota | NIM / NPM | Kartu yang Dikerjakan | Branch Git |
| :--- | :--- | :--- | :--- | :--- |
| 1 | [Nama Anggota 1] | [NPM 1] | [Nama Kartu 1, misal: Katalog Daftar Ternak] | `fitur-[nama-kartu-1]` |
| 2 | [Nama Anggota 2] | [NPM 2] | [Nama Kartu 2, misal: Detail Kandang & Spesifikasi Ternak] | `fitur-[nama-kartu-2]` |
| 3 | [Nama Anggota 3] | [NPM 3] | [Nama Kartu 3, misal: Dokumentasi & Uji Pengguna] | `docs-[nama-kartu-3]` |

---

## 🎯 Asumsi Paling Berisiko & Bentuk MVP

* **Asumsi Paling Berisiko:** Pembeli mau memilih dan memesan hewan ternak secara daring jika disajikan informasi bobot hidup, usia gigi, status vaksinasi/bebas PMK, serta profil kandang yang transparan.
* **Bentuk MVP yang Dipilih:** Prototipe klik (*Clickable Prototype*) berbasis Google Stitch.
* **Alasan Pemilihan:** Tim memilih bentuk prototipe klik karena paling cepat dan hemat biaya untuk memvalidasi apakah kelengkapan informasi ternak dan sertifikasi kandang pada katalog sudah cukup meyakinkan calon pembeli, tanpa perlu membangun sistem transaksi pembayaran dan logistik pengiriman terlebih dahulu.

---

## 🚀 Cara Membuka atau Menjalankan MVP

1. Buka tautan prototipe interaktif melalui browser: **[Masukkan Tautan Google Stitch / Tautan MVP di sini]**
2. Pilih daftar hewan ternak yang tersedia pada halaman utama (*Ternak Siap Kirim*).
3. Klik tombol **"Lihat Detail Kandang"** atau kartu hewan untuk melihat spesifikasi bobot, usia, status bebas PMK, dan informasi peternak.

> **Catatan:** Pastikan repositori ini dapat diakses oleh akun kolaborator **`sugacode`** untuk keperluan penilaian.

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

* **Repositori GitHub:** [Masukkan Tautan Repositori GitHub Tim]
* **Papan Kerja (Trello / Jira / Notion):** [Masukkan Tautan Papan Kerja Tim]

---

## 📸 Dokumentasi Alur Utama

*(Pilih salah satu: cantumkan tautan rekaman layar alur utama atau tampilkan 3 tangkapan layar yang memperlihatkan alur utama aplikasi)*

* **Rekaman Layar Alur Utama:** [Masukkan Tautan Google Drive / YouTube Unlisted jika memakai video]

| 1. Halaman Katalog Ternak | 2. Spesifikasi & Sertifikasi Hewan | 3. Detail Kandang & Peternak |
| :---: | :---: | :---: |
| ![Halaman Katalog](assets/screenshot-1.png) | ![Spesifikasi Hewan](assets/screenshot-2.png) | ![Detail Kandang](assets/screenshot-3.png) |

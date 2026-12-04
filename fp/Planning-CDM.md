# Final Project Sistem Basis Data 2026
# Conceptual Data Model (CDM) — Bisnis Penginapan ITS

## Identitas Kelompok

**Nama Proyek:** Bisnis Penginapan ITS

| No. | Nama Anggota | NRP |
|---:|---|---|
| 1 | Joshua Christian Lionel | 5053261002 |
| 2 | Keijiro Majesta Arthawan | 5053261013 |
| 3 | I Gede Made Turus Manubagia | 5053261050 |
| 4 | Fahri Achmad Muzaqie | 5053261012 |

---

## 1. Gambaran Sistem

Bisnis Penginapan ITS merupakan sistem pengelolaan penginapan yang terbuka untuk masyarakat umum serta menyediakan program diskon khusus bagi sivitas akademika dan keluarga besar ITS (mahasiswa, keluarga mahasiswa, dosen, dan pegawai) setelah melalui proses verifikasi.

Ruang lingkup konseptual sistem meliputi:
- Pengelolaan data admin sebagai pengelola sistem, data master, dan verifikator.
- Pengelolaan data karyawan yang bertugas menangani operasional harian.
- Pengelolaan data pelanggan dan verifikasi kategori afiliasi ITS.
- Pengelolaan data kamar dan tarif dasar.
- Pengelolaan transaksi reservasi kamar beserta penerapan diskon.
- Pencatatan pembayaran reservasi.
- Pengelolaan menu serta transaksi pemesanan makanan dan minuman.
- Pengelolaan katalog dan pemesanan layanan tambahan selama menginap.

---

## 2. Daftar Entitas Utama

Dalam rancangan konseptual (CDM), sistem terdiri dari **9 entitas utama** tanpa tabel penghubung fisik:

| No. | Nama Entitas | Deskripsi Konseptual |
|---:|---|---|
| 1 | **Pelanggan** (`Customer`) | Pihak yang melakukan pemesanan dan menginap (umum maupun afiliasi ITS). |
| 2 | **Admin** (`Admin`) | Pengelola sistem penginapan yang mengatur data master (kamar, menu, layanan), data karyawan, serta memverifikasi afiliasi ITS pelanggan. |
| 3 | **Karyawan** (`Employee`) | Petugas operasional penginapan yang menangani reservasi, pembayaran, pesanan makanan, dan layanan tambahan tamu. |
| 4 | **Kamar** (`Room`) | Unit kamar fisik yang disewakan beserta jenis dan harga dasarnya. |
| 5 | **Reservasi** (`Reservation`) | Transaksi utama pemesanan kamar oleh pelanggan pada periode tanggal tertentu. |
| 6 | **Pembayaran** (`Payment`) | Transaksi pelunasan atau uang muka atas tagihan reservasi. |
| 7 | **Menu** (`Menu Item`) | Daftar makanan dan minuman yang ditawarkan penginapan. |
| 8 | **Pesanan Makanan** (`Food Order`) | Transaksi pemesanan makanan/minuman yang terhubung dengan reservasi tamu. |
| 9 | **Layanan Tambahan** (`Service`) | Daftar fasilitas atau jasa ekstra di luar sewa kamar (misalnya laundry, antar-jemput, extra bed). |

---

## 3. Detail Entitas dan Atribut

### 1. Pelanggan (`Customer`)
Menyimpan profil dan status afiliasi ITS pelanggan.
- **Nama Lengkap** *(Identifier / Wajib)*
- **Nomor Identitas** (KTP/SIM/Paspor) *(Identifier)*
- **Email**
- **Nomor Telepon**
- **Alamat**
- **Kategori Pelanggan** (Umum, Mahasiswa ITS, Keluarga Mahasiswa ITS, Dosen ITS, Pegawai ITS)
- **Detail Afiliasi ITS** (NRP/NIP/keterangan hubungan, jika kategori khusus)
- **Status Verifikasi** (Terverifikasi / Belum Terverifikasi)

### 2. Admin (`Admin`)
Menyimpan data pengelola sistem dan manajemen penginapan.
- **Kode Admin** *(Identifier)*
- **Username** *(Identifier)*
- **Nama Lengkap**
- **Email**
- **Nomor Telepon**
- **Peran Admin** (Super Admin, Admin Operasional, Admin Keuangan)
- **Status Akun** (Aktif, Nonaktif)

### 3. Karyawan (`Employee`)
Menyimpan data petugas operasional harian penginapan yang dikelola oleh admin.
- **Kode Karyawan** *(Identifier)*
- **Nama Lengkap**
- **Email**
- **Nomor Telepon**
- **Jabatan** (Resepsionis, Kasir, Housekeeping, Staff F&B / Room Service)
- **Tanggal Masuk Kerja**
- **Status Kepegawaian** (Aktif, Nonaktif, Resign)

### 4. Kamar (`Room`)
Menyimpan informasi unit kamar yang tersedia di penginapan.
- **Nomor Kamar** *(Identifier)*
- **Tipe Kamar** (Standard, Deluxe, Family)
- **Deskripsi Kamar**
- **Kapasitas Maksimal Tamu**
- **Harga Dasar per Malam**
- **Lantai**
- **Status Kamar** (Tersedia, Terisi, Perawatan, Dibersihkan)

### 5. Reservasi (`Reservation`)
Mencatat kesepakatan pemesanan kamar oleh pelanggan.
- **Kode Reservasi** *(Identifier)*
- **Tanggal Pemesanan**
- **Tanggal Check-in**
- **Tanggal Check-out**
- **Jumlah Tamu**
- **Subtotal Kamar**
- **Nominal Diskon**
- **Nominal Pajak**
- **Total Akhir**
- **Status Reservasi** (Pending, Dikonfirmasi, Check-in, Selesai, Dibatalkan)
- **Catatan Tambahan**

### 6. Pembayaran (`Payment`)
Mencatat arus pembayaran yang masuk untuk suatu reservasi.
- **Kode Pembayaran** *(Identifier)*
- **Metode Pembayaran** (Tunai, Transfer Bank, QRIS)
- **Nominal Pembayaran**
- **Waktu Pembayaran**
- **Status Pembayaran** (Pending, Lunas, Gagal, Dikembalikan)
- **Bukti Pembayaran**

### 7. Menu (`Menu Item`)
Menyimpan katalog hidangan makanan dan minuman.
- **Nama Menu** *(Identifier)*
- **Kategori Menu** (Makanan Utama, Minuman, Camilan, Sarapan)
- **Deskripsi Menu**
- **Harga Menu**
- **Status Ketersediaan** (Tersedia / Habis)

### 8. Pesanan Makanan (`Food Order`)
Mencatat permintaan makanan/minuman selama masa menginap.
- **Kode Pesanan** *(Identifier)*
- **Waktu Pemesanan**
- **Lokasi Pengantaran** (Nomor kamar / area penginapan)
- **Total Harga Pesanan**
- **Status Pesanan** (Pending, Diproses, Diantar, Dibatalkan)

### 9. Layanan Tambahan (`Service`)
Menyimpan katalog jasa tambahan yang dapat dipilih tamu.
- **Nama Layanan** *(Identifier)*
- **Deskripsi Layanan**
- **Harga Layanan**
- **Skema Tarif** (Per penggunaan, per jam, per hari)
- **Status Ketersediaan** (Aktif / Tidak Aktif)

---

## 4. Relasi Konseptual Antar Entitas

Pada tingkat CDM, hubungan banyak-ke-banyak (**M:N**) digambarkan secara langsung antar-entitas utama tanpa memecahnya menjadi tabel perantara.

| Entitas Asal | Nama Relasi | Entitas Tujuan | Kardinalitas | Atribut pada Relasi & Keterangan |
|---|---|---|---|---|
| **Admin** | Mengelola | **Karyawan** | `1 : N` | Satu admin dapat mengelola/mendaftarkan banyak data karyawan. |
| **Admin** | Memverifikasi | **Pelanggan** | `1 : N` | Satu admin dapat memverifikasi afiliasi ITS banyak pelanggan (opsional untuk pelanggan umum). |
| **Admin** | Mengelola | **Kamar** | `1 : N` | Satu admin dapat mengelola data dan tarif banyak unit kamar. |
| **Admin** | Mengelola | **Menu** | `1 : N` | Satu admin dapat mengelola banyak item menu makanan dan minuman. |
| **Admin** | Mengelola | **Layanan Tambahan** | `1 : N` | Satu admin dapat mengelola banyak katalog layanan tambahan. |
| **Pelanggan** | Melakukan | **Reservasi** | `1 : N` | Satu pelanggan dapat membuat banyak reservasi. |
| **Karyawan** | Menangani | **Reservasi** | `1 : N` | Satu karyawan dapat menangani banyak reservasi (opsional jika pesan mandiri/online). |
| **Reservasi** | Memesan | **Kamar** | `M : N` | Satu reservasi bisa memesan banyak kamar; satu kamar bisa dipesan di banyak reservasi berbeda tanggal. *(Atribut relasi: harga per malam saat transaksi, jumlah malam, subtotal kamar).* |
| **Reservasi** | Memiliki | **Pembayaran** | `1 : N` | Satu reservasi dapat dibayar bertahap (DP dan pelunasan). |
| **Karyawan** | Menerima | **Pembayaran** | `1 : N` | Satu karyawan dapat memverifikasi/menerima banyak pembayaran. |
| **Reservasi** | Mengajukan | **Pesanan Makanan** | `1 : N` | Satu reservasi dapat melakukan beberapa kali pemesanan makanan. |
| **Karyawan** | Memproses | **Pesanan Makanan** | `1 : N` | Satu karyawan dapat memproses banyak pesanan makanan. |
| **Pesanan Makanan** | Berisi | **Menu** | `M : N` | Satu pesanan berisi beberapa item menu; satu menu bisa dipesan berkali-kali. *(Atribut relasi: kuantitas, harga satuan saat transaksi, subtotal item).* |
| **Reservasi** | Menggunakan | **Layanan Tambahan** | `M : N` | Satu reservasi dapat memesan berbagai layanan ekstra; satu layanan bisa dipakai banyak reservasi. *(Atribut relasi: waktu pesan, kuantitas, harga saat transaksi, subtotal layanan, status layanan, karyawan penanggung jawab).* |

---

## 5. Conceptual Data Model (CDM Diagram)

```mermaid
erDiagram
    ADMIN o|--o{ KARYAWAN : "mengelola (1:N)"
    ADMIN o|--o{ PELANGGAN : "memverifikasi (1:N)"
    ADMIN o|--o{ KAMAR : "mengelola (1:N)"
    ADMIN o|--o{ MENU : "mengelola (1:N)"
    ADMIN o|--o{ LAYANAN_TAMBAHAN : "mengelola (1:N)"

    PELANGGAN ||--o{ RESERVASI : "melakukan (1:N)"
    KARYAWAN o|--o{ RESERVASI : "menangani (1:N)"
    KARYAWAN o|--o{ PEMBAYARAN : "menerima (1:N)"
    KARYAWAN o|--o{ PESANAN_MAKANAN : "memproses (1:N)"

    RESERVASI }|--|{ KAMAR : "memesan (M:N)"
    RESERVASI ||--o{ PEMBAYARAN : "memiliki (1:N)"
    RESERVASI ||--o{ PESANAN_MAKANAN : "mengajukan (1:N)"
    RESERVASI }o--o{ LAYANAN_TAMBAHAN : "menggunakan (M:N)"

    PESANAN_MAKANAN }|--|{ MENU : "berisi (M:N)"
```
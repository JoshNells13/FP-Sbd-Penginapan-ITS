# Final Project Sistem Basis Data 2026
# Rancangan Database Bisnis Penginapan ITS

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

Bisnis Penginapan ITS merupakan sistem pengelolaan penginapan yang terbuka untuk masyarakat umum. Penginapan menyediakan program diskon khusus bagi mahasiswa ITS, keluarga mahasiswa ITS, dosen, dan pegawai ITS sesuai ketentuan yang berlaku.

Sistem mencakup:
- Pengelolaan pelanggan dan karyawan.
- Pengelolaan kamar dan tipe kamar.
- Reservasi kamar dan pencatatan petugas yang menangani.
- Penerapan diskon khusus pelanggan ITS.
- Pembayaran reservasi.
- Pemesanan makanan dan minuman.
- Pemesanan layanan tambahan.



---

## 2. Daftar 11 Tabel

| No. | Nama Tabel | Fungsi |
|---:|---|---|
| 1 | `customers` | Menyimpan identitas pelanggan dan kategori pelanggan. |
| 2 | `rooms` | Menyimpan data kamar, tipe kamar, kapasitas, dan harga. |
| 3 | `reservations` | Menyimpan transaksi reservasi pelanggan. |
| 4 | `reservation_rooms` | Menghubungkan reservasi dengan kamar yang dipesan (M:N). |
| 5 | `employees` | Menyimpan data karyawan dan petugas penginapan. |
| 6 | `payments` | Menyimpan pembayaran reservasi dan petugas penerima pembayaran. |
| 7 | `menu_items` | Menyimpan daftar makanan dan minuman. |
| 8 | `food_orders` | Menyimpan transaksi pemesanan makanan. |
| 9 | `food_order_items` | Menghubungkan pesanan makanan dengan menu (M:N). |
| 10 | `services` | Menyimpan daftar layanan tambahan penginapan. |
| 11 | `reservation_services` | Menghubungkan reservasi dengan layanan tambahan (M:N). |

---

## 3. Detail Struktur Tabel

Keterangan:
- **PK** = Primary Key.
- **FK** = Foreign Key.
- `DECIMAL(12,2)` digunakan untuk nilai uang.
- `TIMESTAMP` digunakan untuk waktu pencatatan.

### 1. `customers` — Data Pelanggan

Menyimpan identitas pelanggan, baik masyarakat umum maupun pelanggan yang memiliki hubungan dengan ITS.

| Kolom | Tipe Data | Keterangan |
|---|---|---|
| `id` | BIGINT PK | ID pelanggan |
| `full_name` | VARCHAR(100) | Nama lengkap |
| `email` | VARCHAR(100) | Email pelanggan |
| `phone` | VARCHAR(20) | Nomor telepon |
| `identity_number` | VARCHAR(30) | Nomor identitas |
| `address` | TEXT | Alamat pelanggan |
| `customer_category` | VARCHAR(40) | Umum/Mahasiswa ITS/Keluarga Mahasiswa ITS/Dosen ITS/Pegawai ITS |
| `affiliation_detail` | VARCHAR(150), NULL | Keterangan hubungan dengan ITS, jika ada |
| `verification_status` | VARCHAR(20) | Status verifikasi kategori khusus |
| `created_at` | TIMESTAMP | Waktu dibuat |
| `updated_at` | TIMESTAMP | Waktu diperbarui |

**Catatan:** Kategori pelanggan dibuat sebagai atribut pada tabel `customers` agar jumlah tabel tetap 11. Pelanggan kategori khusus harus melalui proses verifikasi sebelum memperoleh diskon.

### 2. `rooms` — Data Kamar

Menyimpan data kamar fisik beserta tipe dan harga dasarnya. Informasi tipe kamar digabungkan di tabel ini agar tidak memerlukan tabel terpisah.

| Kolom | Tipe Data | Keterangan |
|---|---|---|
| `id` | BIGINT PK | ID kamar |
| `room_number` | VARCHAR(10) | Nomor kamar |
| `room_type` | VARCHAR(50) | Jenis kamar, misalnya Standard, Deluxe, atau Family |
| `description` | TEXT | Deskripsi kamar |
| `capacity` | INT | Kapasitas maksimal tamu |
| `base_price` | DECIMAL(12,2) | Harga dasar per malam |
| `floor` | INT | Lantai kamar |
| `status` | VARCHAR(20) | Status kamar |
| `created_at` | TIMESTAMP | Waktu dibuat |
| `updated_at` | TIMESTAMP | Waktu diperbarui |

Contoh status: `available`, `occupied`, `maintenance`, dan `cleaning`.

### 3. `reservations` — Data Reservasi

Mencatat pemesanan kamar yang dilakukan oleh pelanggan.

| Kolom | Tipe Data | Keterangan |
|---|---|---|
| `id` | BIGINT PK | ID reservasi |
| `customer_id` | BIGINT FK | Pelanggan yang melakukan reservasi |
| `handled_by_employee_id` | BIGINT FK, NULL | Karyawan yang menangani reservasi |
| `reservation_code` | VARCHAR(30) | Kode unik reservasi |
| `booking_date` | DATETIME | Waktu pemesanan |
| `check_in_date` | DATE | Tanggal masuk |
| `check_out_date` | DATE | Tanggal keluar |
| `total_guests` | INT | Jumlah tamu |
| `subtotal` | DECIMAL(12,2) | Total harga kamar sebelum diskon |
| `discount_amount` | DECIMAL(12,2) | Nominal diskon |
| `tax_amount` | DECIMAL(12,2) | Pajak jika berlaku |
| `grand_total` | DECIMAL(12,2) | Total akhir reservasi |
| `status` | VARCHAR(20) | Status reservasi |
| `notes` | TEXT | Catatan tambahan |
| `created_at` | TIMESTAMP | Waktu dibuat |
| `updated_at` | TIMESTAMP | Waktu diperbarui |

Contoh status: `pending`, `confirmed`, `checked_in`, `completed`, dan `cancelled`.

### 4. `reservation_rooms` — Detail Kamar Reservasi

Tabel penghubung antara `reservations` dan `rooms`. Satu reservasi dapat memesan beberapa kamar, sedangkan satu kamar dapat dipesan berkali-kali pada periode yang berbeda.

| Kolom | Tipe Data | Keterangan |
|---|---|---|
| `id` | BIGINT PK | ID detail |
| `reservation_id` | BIGINT FK | Reservasi |
| `room_id` | BIGINT FK | Kamar yang dipesan |
| `price_per_night` | DECIMAL(12,2) | Harga kamar saat pemesanan |
| `number_of_nights` | INT | Jumlah malam |
| `subtotal` | DECIMAL(12,2) | Total harga kamar |
| `created_at` | TIMESTAMP | Waktu dibuat |

**Relasi:** `reservations` M:N `rooms`.

Harga disimpan sebagai snapshot agar perubahan harga kamar tidak mengubah transaksi lama. Tambahkan constraint `UNIQUE(reservation_id, room_id)` agar kamar yang sama tidak tercatat dua kali dalam satu reservasi.

### 5. `employees` — Data Karyawan

Menyimpan identitas karyawan yang bekerja di penginapan. Karyawan dapat menangani reservasi, menerima pembayaran, dan memproses pesanan pelanggan.

| Kolom | Tipe Data | Keterangan |
|---|---|---|
| `id` | BIGINT PK | ID karyawan |
| `employee_code` | VARCHAR(20) | Kode unik karyawan |
| `full_name` | VARCHAR(100) | Nama lengkap |
| `email` | VARCHAR(100) | Email karyawan |
| `phone` | VARCHAR(20) | Nomor telepon |
| `position` | VARCHAR(50) | Jabatan, misalnya manajer/resepsionis/kasir/housekeeping |
| `hire_date` | DATE | Tanggal mulai bekerja |
| `employment_status` | VARCHAR(20) | Status karyawan |
| `created_at` | TIMESTAMP | Waktu dibuat |
| `updated_at` | TIMESTAMP | Waktu diperbarui |

Contoh status: `active`, `inactive`, dan `resigned`. Tabel ini menyimpan data kepegawaian dasar; akun login dan hak akses aplikasi belum termasuk dalam ruang lingkup 11 tabel.

### 6. `payments` — Pembayaran

Mencatat pembayaran untuk reservasi. Satu reservasi dapat memiliki beberapa pembayaran, misalnya uang muka dan pelunasan.

| Kolom | Tipe Data | Keterangan |
|---|---|---|
| `id` | BIGINT PK | ID pembayaran |
| `reservation_id` | BIGINT FK | Reservasi |
| `received_by_employee_id` | BIGINT FK, NULL | Karyawan yang menerima atau memverifikasi pembayaran |
| `payment_code` | VARCHAR(30) | Kode pembayaran |
| `payment_method` | VARCHAR(30) | Tunai/Transfer Bank/QRIS |
| `amount` | DECIMAL(12,2) | Nominal pembayaran |
| `payment_date` | DATETIME | Waktu pembayaran |
| `payment_status` | VARCHAR(20) | Status pembayaran |
| `proof_of_payment` | VARCHAR(255), NULL | Lokasi bukti pembayaran |
| `created_at` | TIMESTAMP | Waktu dibuat |
| `updated_at` | TIMESTAMP | Waktu diperbarui |

Contoh status: `pending`, `paid`, `failed`, dan `refunded`.

### 7. `menu_items` — Daftar Menu

Menyimpan daftar makanan dan minuman yang tersedia. Kategori menu disimpan sebagai atribut agar tidak menambah jumlah tabel.

| Kolom | Tipe Data | Keterangan |
|---|---|---|
| `id` | BIGINT PK | ID menu |
| `name` | VARCHAR(100) | Nama makanan/minuman |
| `category` | VARCHAR(40) | Makanan utama/Minuman/Camilan/Sarapan |
| `description` | TEXT | Deskripsi menu |
| `price` | DECIMAL(12,2) | Harga menu |
| `availability_status` | BOOLEAN | Ketersediaan menu |
| `created_at` | TIMESTAMP | Waktu dibuat |
| `updated_at` | TIMESTAMP | Waktu diperbarui |

### 8. `food_orders` — Pesanan Makanan

Mencatat transaksi pemesanan makanan dan minuman yang terkait dengan reservasi.

| Kolom | Tipe Data | Keterangan |
|---|---|---|
| `id` | BIGINT PK | ID pesanan |
| `reservation_id` | BIGINT FK | Reservasi terkait |
| `handled_by_employee_id` | BIGINT FK, NULL | Karyawan yang memproses pesanan |
| `order_code` | VARCHAR(30) | Kode pesanan |
| `order_date` | DATETIME | Waktu pemesanan |
| `delivery_location` | VARCHAR(100) | Lokasi pengantaran, misalnya nomor kamar |
| `total_amount` | DECIMAL(12,2) | Total harga pesanan |
| `status` | VARCHAR(20) | Status pesanan |
| `created_at` | TIMESTAMP | Waktu dibuat |
| `updated_at` | TIMESTAMP | Waktu diperbarui |

Contoh status: `pending`, `processing`, `delivered`, dan `cancelled`.

### 9. `food_order_items` — Detail Pesanan Makanan

Tabel penghubung antara `food_orders` dan `menu_items`. Satu pesanan dapat berisi banyak menu dan satu menu dapat muncul di banyak pesanan.

| Kolom | Tipe Data | Keterangan |
|---|---|---|
| `id` | BIGINT PK | ID detail |
| `food_order_id` | BIGINT FK | Pesanan makanan |
| `menu_item_id` | BIGINT FK | Menu yang dipesan |
| `quantity` | INT | Jumlah pesanan |
| `price` | DECIMAL(12,2) | Harga saat transaksi |
| `subtotal` | DECIMAL(12,2) | Total harga item |
| `created_at` | TIMESTAMP | Waktu dibuat |

**Relasi:** `food_orders` M:N `menu_items`.

Harga disimpan sebagai snapshot agar perubahan harga menu tidak mengubah transaksi sebelumnya.

### 10. `services` — Daftar Layanan Tambahan

Menyimpan layanan tambahan yang dapat dipesan pelanggan selama menginap.

| Kolom | Tipe Data | Keterangan |
|---|---|---|
| `id` | BIGINT PK | ID layanan |
| `name` | VARCHAR(100) | Nama layanan |
| `description` | TEXT | Deskripsi layanan |
| `price` | DECIMAL(12,2) | Harga layanan |
| `pricing_type` | VARCHAR(30) | Per penggunaan/per jam/per hari |
| `status` | BOOLEAN | Status ketersediaan |
| `created_at` | TIMESTAMP | Waktu dibuat |
| `updated_at` | TIMESTAMP | Waktu diperbarui |

Contoh: laundry, antar-jemput, penyewaan kendaraan, dan extra bed.

### 11. `reservation_services` — Layanan Tambahan pada Reservasi

Tabel penghubung antara `reservations` dan `services`. Satu reservasi dapat memesan beberapa jenis layanan, dan satu jenis layanan dapat digunakan pada banyak reservasi.

| Kolom | Tipe Data | Keterangan |
|---|---|---|
| `id` | BIGINT PK | ID detail layanan |
| `reservation_id` | BIGINT FK | Reservasi terkait |
| `service_id` | BIGINT FK | Layanan yang dipesan |
| `handled_by_employee_id` | BIGINT FK, NULL | Karyawan yang menangani layanan |
| `order_date` | DATETIME | Waktu pemesanan |
| `quantity` | INT | Jumlah layanan |
| `price` | DECIMAL(12,2) | Harga saat transaksi |
| `subtotal` | DECIMAL(12,2) | Total harga layanan |
| `status` | VARCHAR(20) | Status layanan |
| `notes` | TEXT | Catatan tambahan |
| `created_at` | TIMESTAMP | Waktu dibuat |
| `updated_at` | TIMESTAMP | Waktu diperbarui |

**Relasi:** `reservations` M:N `services`.

Harga disimpan sebagai snapshot agar perubahan harga layanan tidak mengubah transaksi lama.

---

## 4. Relasi Antar Tabel

| Tabel Asal | Tabel Tujuan | Kardinalitas | Keterangan |
|---|---|---|---|
| `customers` | `reservations` | 1 : N | Satu pelanggan dapat membuat banyak reservasi. |
| `employees` | `reservations` | 1 : N | Satu karyawan dapat menangani banyak reservasi; reservasi dapat belum ditangani. |
| `employees` | `payments` | 1 : N | Satu karyawan dapat menerima atau memverifikasi banyak pembayaran. |
| `employees` | `food_orders` | 1 : N | Satu karyawan dapat memproses banyak pesanan makanan. |
| `employees` | `reservation_services` | 1 : N | Satu karyawan dapat menangani banyak pesanan layanan. |
| `reservations` | `rooms` | M : N | Melalui `reservation_rooms`. |
| `reservations` | `payments` | 1 : N | Satu reservasi dapat memiliki beberapa pembayaran. |
| `reservations` | `food_orders` | 1 : N | Satu reservasi dapat memiliki beberapa pesanan makanan. |
| `food_orders` | `menu_items` | M : N | Melalui `food_order_items`. |
| `reservations` | `services` | M : N | Melalui `reservation_services`. |

### Penjelasan Relasi M:N

**1. Reservasi dan Kamar**

Satu reservasi dapat mencakup beberapa kamar, misalnya pelanggan memesan tiga kamar untuk keluarganya. Satu kamar juga dapat muncul pada banyak reservasi yang berbeda selama tanggal menginapnya tidak bertabrakan. Relasi ini dijembatani oleh `reservation_rooms`.

**2. Pesanan Makanan dan Menu**

Satu pesanan makanan dapat berisi beberapa menu, misalnya nasi goreng, air mineral, dan kopi. Menu yang sama juga dapat dipesan pada transaksi berbeda. Relasi ini dijembatani oleh `food_order_items`.

**3. Reservasi dan Layanan Tambahan**

Satu reservasi dapat menggunakan beberapa layanan, misalnya laundry dan antar-jemput. Satu jenis layanan juga dapat dipesan oleh banyak reservasi. Relasi ini dijembatani oleh `reservation_services`.

---

## 5. ERD (Entity Relationship Diagram)

```mermaid
erDiagram
    CUSTOMERS ||--o{ RESERVATIONS : makes
    EMPLOYEES o|--o{ RESERVATIONS : handles
    EMPLOYEES o|--o{ PAYMENTS : receives
    EMPLOYEES o|--o{ FOOD_ORDERS : processes
    EMPLOYEES o|--o{ RESERVATION_SERVICES : handles

    RESERVATIONS ||--|{ RESERVATION_ROOMS : contains
    ROOMS ||--o{ RESERVATION_ROOMS : booked_in

    RESERVATIONS ||--o{ PAYMENTS : has

    RESERVATIONS ||--o{ FOOD_ORDERS : places
    FOOD_ORDERS ||--|{ FOOD_ORDER_ITEMS : contains
    MENU_ITEMS ||--o{ FOOD_ORDER_ITEMS : selected

    RESERVATIONS ||--o{ RESERVATION_SERVICES : requests
    SERVICES ||--o{ RESERVATION_SERVICES : selected
```

**Catatan kardinalitas:** Diagram menunjukkan hubungan konseptual. Setiap baris pada tabel penghubung menghubungkan satu pasangan entitas. Constraint dan validasi aplikasi tetap diperlukan untuk memastikan aturan bisnis.

---

## 6. Alur Bisnis Sistem

1. Pelanggan mendaftarkan identitas dan kategori pelanggan.
2. Jika pelanggan memilih kategori khusus ITS, petugas melakukan verifikasi.
3. Pelanggan memilih tanggal check-in, check-out, jumlah tamu, dan kamar.
4. Sistem memeriksa ketersediaan kamar pada rentang tanggal yang dipilih.
5. Pelanggan membuat reservasi; detail kamar disimpan di `reservation_rooms`.
6. Karyawan memverifikasi kategori pelanggan khusus ITS. Sistem menerapkan diskon sesuai aturan bisnis dan menyimpan nominal diskon pada reservasi.
7. Pelanggan melakukan pembayaran dan data dicatat di `payments`, termasuk karyawan yang menerima atau memverifikasi pembayaran jika dilakukan secara langsung.
8. Selama menginap, pelanggan dapat memesan makanan melalui `food_orders` dan `food_order_items`; karyawan yang memproses pesanan dapat dicatat.
9. Pelanggan dapat memesan layanan tambahan melalui `reservation_services` dan petugas yang menanganinya dapat dicatat.
10. Sistem menyimpan riwayat transaksi berdasarkan reservasi.

---

## 7. Aturan dan Catatan Perancangan

1. **Pemeriksaan ketersediaan kamar:** Jangan hanya mengandalkan `rooms.status`. Sistem harus memeriksa bentrok tanggal reservasi. Dua reservasi aktif tidak boleh menggunakan kamar yang sama pada rentang waktu yang tumpang tindih.
2. **Harga transaksi:** Simpan harga saat transaksi pada tabel penghubung/detail, yaitu `reservation_rooms`, `food_order_items`, dan `reservation_services`.
3. **Verifikasi diskon:** Diskon khusus ITS hanya dapat diterapkan jika kategori pelanggan telah diverifikasi. Dalam rancangan 11 tabel ini, persentase dan ketentuan diskon dikelola sebagai aturan bisnis aplikasi, sedangkan nominal diskon aktual disimpan pada `reservations`. Jika pengelola membutuhkan pengaturan program diskon secara dinamis dari database, tambahkan tabel `discounts` pada pengembangan berikutnya.
4. **Pembayaran:** Total pembayaran yang berhasil harus diperiksa terhadap total tagihan reservasi. Status pembayaran dan reservasi harus dikelola secara konsisten.
5. **Data karyawan:** Kolom FK karyawan boleh `NULL` jika transaksi dibuat secara online atau belum ditangani petugas. Jika transaksi dilakukan langsung di resepsionis, sistem sebaiknya mencatat karyawan yang bertugas.
6. **Integritas data:** Gunakan foreign key, unique constraint, dan validasi nilai untuk menjaga konsistensi.
7. **Transaksi database:** Gunakan database transaction ketika membuat reservasi beserta detail kamar agar tidak ada data yang tersimpan sebagian.
8. **Aturan jumlah detail:** Setiap tabel penghubung menyimpan satu baris untuk satu pasangan entitas. Terapkan unique constraint pada pasangan FK yang sesuai, kecuali jika kebutuhan bisnis mengizinkan pengulangan.
9. **Batasan layanan:** `reservation_services` berfungsi sebagai tabel penghubung sekaligus detail pemesanan layanan. Jika kelak dibutuhkan satu pesanan layanan dengan beberapa detail terpisah, struktur dapat dikembangkan.

---

## 8. Batasan Ruang Lingkup

Untuk mempertahankan jumlah tepat 11 tabel, beberapa data disederhanakan:
- Kategori pelanggan disimpan sebagai atribut `customer_category` pada `customers`.
- Tipe kamar disimpan sebagai atribut `room_type` pada `rooms`.
- Kategori makanan disimpan sebagai atribut `category` pada `menu_items`.
- Ketentuan persentase dan periode diskon belum dikelola melalui tabel terpisah; diskon disederhanakan menjadi aturan bisnis aplikasi dan nilai aktual pada reservasi.
- Akun login admin/karyawan, hak akses, fasilitas kamar, ulasan, dan keluhan belum dimasukkan.
- Data pembayaran pada rancangan ini hanya terkait reservasi; penggabungan tagihan makanan dan layanan ke pembayaran akhir memerlukan pengembangan aturan transaksi.

**Kesimpulan:** Rancangan 11 tabel ini mencakup proses utama Bisnis Penginapan ITS, yaitu pelanggan, karyawan, kamar, reservasi, penerapan diskon, pembayaran, pemesanan makanan, dan layanan tambahan. Tiga relasi M:N direalisasikan melalui `reservation_rooms`, `food_order_items`, dan `reservation_services`.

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
- Pengelolaan admin sebagai pengelola sistem, data master, dan verifikator.
- Pengelolaan karyawan sebagai petugas operasional harian.
- Pengelolaan pelanggan dan verifikasi kategori afiliasi ITS.
- Pengelolaan kamar dan tipe kamar.
- Reservasi kamar dan pencatatan karyawan yang menangani.
- Penerapan diskon khusus pelanggan ITS.
- Pembayaran reservasi.
- Pemesanan makanan dan minuman.
- Pemesanan layanan tambahan.

---

## 2. Daftar 12 Tabel

| No. | Nama Tabel | Fungsi |
|---:|---|---|
| 1 | `customers` | Menyimpan identitas pelanggan, kategori pelanggan, dan status verifikasi ITS. |
| 2 | `admins` | Menyimpan data dan akun pengelola/admin sistem penginapan. |
| 3 | `employees` | Menyimpan data karyawan operasional penginapan yang dikelola oleh admin. |
| 4 | `rooms` | Menyimpan data kamar, tipe kamar, kapasitas, dan harga. |
| 5 | `reservations` | Menyimpan transaksi reservasi pelanggan. |
| 6 | `reservation_rooms` | Menghubungkan reservasi dengan kamar yang dipesan (M:N). |
| 7 | `payments` | Menyimpan pembayaran reservasi dan karyawan penerima pembayaran. |
| 8 | `menu_items` | Menyimpan daftar makanan dan minuman. |
| 9 | `food_orders` | Menyimpan transaksi pemesanan makanan. |
| 10 | `food_order_items` | Menghubungkan pesanan makanan dengan menu (M:N). |
| 11 | `services` | Menyimpan daftar layanan tambahan penginapan. |
| 12 | `reservation_services` | Menghubungkan reservasi dengan layanan tambahan (M:N). |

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
| `verified_by_admin_id` | BIGINT FK, NULL | Admin yang memverifikasi afiliasi ITS pelanggan |
| `created_at` | TIMESTAMP | Waktu dibuat |
| `updated_at` | TIMESTAMP | Waktu diperbarui |

**Catatan:** Kategori pelanggan dibuat sebagai atribut pada tabel `customers` agar jumlah tabel tetap 12. Pelanggan kategori khusus harus melalui proses verifikasi oleh admin sebelum memperoleh diskon.

### 2. `admins` — Data Admin

Menyimpan data pengelola sistem penginapan. Admin bertanggung jawab mengelola data karyawan, data master (kamar, menu, layanan tambahan), serta memverifikasi afiliasi ITS pelanggan.

| Kolom | Tipe Data | Keterangan |
|---|---|---|
| `id` | BIGINT PK | ID admin |
| `admin_code` | VARCHAR(20) UNIQUE | Kode unik admin |
| `username` | VARCHAR(50) UNIQUE | Nama pengguna untuk login sistem |
| `password_hash` | VARCHAR(255) | Kata sandi terenkripsi (hash) |
| `full_name` | VARCHAR(100) | Nama lengkap admin |
| `email` | VARCHAR(100) UNIQUE | Email admin |
| `phone` | VARCHAR(20) | Nomor telepon |
| `role` | VARCHAR(30) | Peran admin (`super_admin`, `operational_admin`, `finance_admin`) |
| `status` | VARCHAR(20) | Status akun admin |
| `created_at` | TIMESTAMP | Waktu dibuat |
| `updated_at` | TIMESTAMP | Waktu diperbarui |

Contoh status: `active` dan `inactive`.

### 3. `employees` — Data Karyawan

Menyimpan identitas karyawan operasional yang bekerja di penginapan. Karyawan dikelola oleh admin dan bertugas menangani reservasi, menerima pembayaran, memproses pesanan makanan, serta menangani layanan tambahan tamu.

| Kolom | Tipe Data | Keterangan |
|---|---|---|
| `id` | BIGINT PK | ID karyawan |
| `managed_by_admin_id` | BIGINT FK, NULL | Admin yang mengelola data karyawan |
| `employee_code` | VARCHAR(20) UNIQUE | Kode unik karyawan |
| `full_name` | VARCHAR(100) | Nama lengkap |
| `email` | VARCHAR(100) | Email karyawan |
| `phone` | VARCHAR(20) | Nomor telepon |
| `position` | VARCHAR(50) | Jabatan operasional, misalnya resepsionis/kasir/housekeeping/room service |
| `hire_date` | DATE | Tanggal mulai bekerja |
| `employment_status` | VARCHAR(20) | Status karyawan |
| `created_at` | TIMESTAMP | Waktu dibuat |
| `updated_at` | TIMESTAMP | Waktu diperbarui |

Contoh status: `active`, `inactive`, dan `resigned`. Tabel ini berfokus pada data kepegawaian operasional, sedangkan pengelolaan sistem dan data master berada pada tabel `admins`.

### 4. `rooms` — Data Kamar

Menyimpan data kamar fisik beserta tipe dan harga dasarnya. Informasi tipe kamar digabungkan di tabel ini agar tidak memerlukan tabel terpisah.

| Kolom | Tipe Data | Keterangan |
|---|---|---|
| `id` | BIGINT PK | ID kamar |
| `managed_by_admin_id` | BIGINT FK, NULL | Admin yang mengelola data kamar |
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

### 5. `reservations` — Data Reservasi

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

### 6. `reservation_rooms` — Detail Kamar Reservasi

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

### 7. `payments` — Pembayaran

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

### 8. `menu_items` — Daftar Menu

Menyimpan daftar makanan dan minuman yang tersedia. Kategori menu disimpan sebagai atribut agar tidak menambah jumlah tabel.

| Kolom | Tipe Data | Keterangan |
|---|---|---|
| `id` | BIGINT PK | ID menu |
| `managed_by_admin_id` | BIGINT FK, NULL | Admin yang mengelola data menu |
| `name` | VARCHAR(100) | Nama makanan/minuman |
| `category` | VARCHAR(40) | Makanan utama/Minuman/Camilan/Sarapan |
| `description` | TEXT | Deskripsi menu |
| `price` | DECIMAL(12,2) | Harga menu |
| `availability_status` | BOOLEAN | Ketersediaan menu |
| `created_at` | TIMESTAMP | Waktu dibuat |
| `updated_at` | TIMESTAMP | Waktu diperbarui |

### 9. `food_orders` — Pesanan Makanan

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

### 10. `food_order_items` — Detail Pesanan Makanan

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

### 11. `services` — Daftar Layanan Tambahan

Menyimpan layanan tambahan yang dapat dipesan pelanggan selama menginap.

| Kolom | Tipe Data | Keterangan |
|---|---|---|
| `id` | BIGINT PK | ID layanan |
| `managed_by_admin_id` | BIGINT FK, NULL | Admin yang mengelola data layanan |
| `name` | VARCHAR(100) | Nama layanan |
| `description` | TEXT | Deskripsi layanan |
| `price` | DECIMAL(12,2) | Harga layanan |
| `pricing_type` | VARCHAR(30) | Per penggunaan/per jam/per hari |
| `status` | BOOLEAN | Status ketersediaan |
| `created_at` | TIMESTAMP | Waktu dibuat |
| `updated_at` | TIMESTAMP | Waktu diperbarui |

Contoh: laundry, antar-jemput, penyewaan kendaraan, dan extra bed.

### 12. `reservation_services` — Layanan Tambahan pada Reservasi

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
| `admins` | `employees` | 1 : N | Satu admin dapat mengelola banyak data karyawan. |
| `admins` | `customers` | 1 : N | Satu admin dapat memverifikasi afiliasi ITS banyak pelanggan. |
| `admins` | `rooms` | 1 : N | Satu admin dapat mengelola data banyak kamar dan tarif dasarnya. |
| `admins` | `menu_items` | 1 : N | Satu admin dapat mengelola banyak item menu makanan dan minuman. |
| `admins` | `services` | 1 : N | Satu admin dapat mengelola banyak daftar layanan tambahan. |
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
    ADMINS o|--o{ EMPLOYEES : manages
    ADMINS o|--o{ CUSTOMERS : verifies
    ADMINS o|--o{ ROOMS : manages
    ADMINS o|--o{ MENU_ITEMS : manages
    ADMINS o|--o{ SERVICES : manages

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

1. Admin mengelola data master penginapan (`rooms`, `menu_items`, `services`) serta mendaftarkan dan mengelola data karyawan operasional (`employees`).
2. Pelanggan mendaftarkan identitas dan kategori pelanggan.
3. Jika pelanggan memilih kategori khusus ITS, admin melakukan verifikasi afiliasi ITS dan tercatat pada `customers.verified_by_admin_id`.
4. Pelanggan memilih tanggal check-in, check-out, jumlah tamu, dan kamar.
5. Sistem memeriksa ketersediaan kamar pada rentang tanggal yang dipilih.
6. Pelanggan membuat reservasi; detail kamar disimpan di `reservation_rooms`. Jika reservasi dibuat di resepsionis, karyawan yang menangani dicatat pada `handled_by_employee_id`.
7. Untuk pelanggan kategori khusus ITS yang telah terverifikasi admin, sistem menerapkan diskon sesuai aturan bisnis dan menyimpan nominal diskon pada reservasi.
8. Pelanggan melakukan pembayaran dan data dicatat di `payments`, termasuk karyawan yang menerima atau memverifikasi pembayaran jika dilakukan secara langsung.
9. Selama menginap, pelanggan dapat memesan makanan melalui `food_orders` dan `food_order_items`; karyawan yang memproses pesanan dicatat.
10. Pelanggan dapat memesan layanan tambahan melalui `reservation_services` dan karyawan yang menanganinya dicatat.
11. Sistem menyimpan riwayat transaksi berdasarkan reservasi.

---

## 7. Aturan dan Catatan Perancangan

1. **Pemeriksaan ketersediaan kamar:** Jangan hanya mengandalkan `rooms.status`. Sistem harus memeriksa bentrok tanggal reservasi. Dua reservasi aktif tidak boleh menggunakan kamar yang sama pada rentang waktu yang tumpang tindih.
2. **Harga transaksi:** Simpan harga saat transaksi pada tabel penghubung/detail, yaitu `reservation_rooms`, `food_order_items`, dan `reservation_services`.
3. **Verifikasi diskon:** Diskon khusus ITS hanya dapat diterapkan jika kategori pelanggan telah diverifikasi oleh admin (`verified_by_admin_id`). Dalam rancangan 12 tabel ini, persentase dan ketentuan diskon dikelola sebagai aturan bisnis aplikasi, sedangkan nominal diskon aktual disimpan pada `reservations`. Jika pengelola membutuhkan pengaturan program diskon secara dinamis dari database, tambahkan tabel `discounts` pada pengembangan berikutnya.
4. **Pemisahan peran admin dan karyawan:** Tabel `admins` bertanggung jawab pada pengelolaan sistem, data master (`rooms`, `menu_items`, `services`), data kepegawaian (`employees`), dan verifikasi afiliasi pelanggan (`customers`), sedangkan tabel `employees` bertanggung jawab pada operasional harian transaksi (`reservations`, `payments`, `food_orders`, dan `reservation_services`).
5. **Pembayaran:** Total pembayaran yang berhasil harus diperiksa terhadap total tagihan reservasi. Status pembayaran dan reservasi harus dikelola secara konsisten.
6. **Data admin dan karyawan:** Kolom FK admin/karyawan boleh `NULL` jika data belum diverifikasi/ditangani petugas atau dibuat secara mandiri melalui kanal online. Jika transaksi dilakukan langsung di resepsionis, sistem sebaiknya mencatat karyawan yang bertugas.
7. **Integritas data:** Gunakan foreign key, unique constraint, dan validasi nilai untuk menjaga konsistensi.
8. **Transaksi database:** Gunakan database transaction ketika membuat reservasi beserta detail kamar agar tidak ada data yang tersimpan sebagian.
9. **Aturan jumlah detail:** Setiap tabel penghubung menyimpan satu baris untuk satu pasangan entitas. Terapkan unique constraint pada pasangan FK yang sesuai, kecuali jika kebutuhan bisnis mengizinkan pengulangan.
10. **Batasan layanan:** `reservation_services` berfungsi sebagai tabel penghubung sekaligus detail pemesanan layanan. Jika kelak dibutuhkan satu pesanan layanan dengan beberapa detail terpisah, struktur dapat dikembangkan.

---

## 8. Batasan Ruang Lingkup

Untuk mempertahankan jumlah tepat 12 tabel, beberapa data disederhanakan:
- Kategori pelanggan disimpan sebagai atribut `customer_category` pada `customers`.
- Tipe kamar disimpan sebagai atribut `room_type` pada `rooms`.
- Kategori makanan disimpan sebagai atribut `category` pada `menu_items`.
- Peran admin disimpan sebagai atribut `role` pada `admins` tanpa tabel RBAC/hak akses terpisah; akun login khusus karyawan, fasilitas kamar, ulasan, dan keluhan belum dimasukkan.
- Ketentuan persentase dan periode diskon belum dikelola melalui tabel terpisah; diskon disederhanakan menjadi aturan bisnis aplikasi dan nilai aktual pada reservasi.
- Data pembayaran pada rancangan ini hanya terkait reservasi; penggabungan tagihan makanan dan layanan ke pembayaran akhir memerlukan pengembangan aturan transaksi.

**Kesimpulan:** Rancangan 12 tabel ini mencakup proses utama Bisnis Penginapan ITS, yaitu pelanggan, admin, karyawan, kamar, reservasi, penerapan diskon, pembayaran, pemesanan makanan, dan layanan tambahan. Tiga relasi M:N direalisasikan melalui `reservation_rooms`, `food_order_items`, dan `reservation_services`.

# 10 Pertanyaan Bisnis Strategis & Kueri SQL — Bisnis Penginapan ITS

Dokumen ini berisi 10 pertanyaan bisnis strategis beserta skrip kueri SQL (MySQL) berdasarkan skema [DDL.sql](DDL.sql) dan data [DML.sql](DML.sql) pada database `penginapan_its`. Kueri disusun secara berjenjang dari tingkat **Easy (3 kueri)**, **Medium (4 kueri)**, hingga **Hard (3 kueri)**.

```sql
USE penginapan_its;
```

---

## Tingkat Easy (Kueri 1–3)

### 1. Monitoring Status Reservasi, Pembayaran (1:1), dan PIC Karyawan `[Easy]`

- **Pertanyaan Bisnis:** Bagaimana daftar seluruh reservasi saat ini beserta data pelanggan, status pembayaran (relasi *one-to-one*), dan karyawan resepsionis yang menanganinya—termasuk reservasi mandiri via web yang belum memiliki petugas?
- **Keputusan/Kebijakan yang Didukung:** Tim *Front Office* dapat segera menindaklanjuti reservasi berstatus `pending` yang belum terbayar atau belum memiliki petugas penanggung jawab agar meminimalkan risiko pembatalan mendadak (*no-show*) dan mencegah kamar terkunci tanpa kepastian pembayaran.
- **Skrip SQL:**

```sql
SELECT
    r.reservation_code,
    c.full_name AS nama_pelanggan,
    c.customer_category,
    r.check_in_date,
    r.check_out_date,
    r.status AS status_reservasi,
    p.payment_code,
    p.payment_method,
    p.amount AS nominal_pembayaran,
    p.payment_status,
    COALESCE(e.full_name, 'Belum Ditangani (Booking Mandiri)') AS petugas_penangan
FROM reservations r
INNER JOIN customers c ON r.customer_id = c.id
INNER JOIN payments p ON r.id = p.reservation_id
LEFT JOIN employees e ON r.handled_by_employee_id = e.id
ORDER BY r.booking_date DESC;
```

---

### 2. Inventarisasi Kamar Siap Jual untuk Tamu *Walk-In* `[Easy]`

- **Pertanyaan Bisnis:** Kamar mana saja yang saat ini berstatus `available` beserta tipe, kapasitas tamu, lantai, dan harga dasarnya?
- **Keputusan/Kebijakan yang Didukung:** Mempercepat proses penawaran kamar kepada tamu *walk-in* di resepsionis serta membantu manajemen menentukan kamar kosong mana yang perlu diprioritaskan untuk promosi *last-minute*.
- **Skrip SQL:**

```sql
SELECT
    room_number,
    room_type,
    floor,
    capacity,
    base_price,
    status
FROM rooms
WHERE status = 'available'
ORDER BY floor ASC, base_price ASC;
```

---

### 3. Ringkasan Ketersediaan dan Rata-Rata Harga Menu F&B per Kategori `[Easy]`

- **Pertanyaan Bisnis:** Berapa jumlah menu makanan/minuman yang sedang tersedia (`availability_status = TRUE`) dan berapa rata-rata harga jual pada setiap kategori menu?
- **Keputusan/Kebijakan yang Didukung:** Mengevaluasi strategi penetapan harga (*pricing*) dan kelengkapan variasi menu F&B per kategori, sehingga pengelola dapat segera mengetahui kategori yang stoknya kosong (misalnya kategori `Snack`) untuk dilakukan pengadaan ulang.
- **Skrip SQL:**

```sql
SELECT
    category,
    COUNT(id) AS jumlah_menu_tersedia,
    ROUND(AVG(price), 2) AS rata_rata_harga
FROM menu_items
WHERE availability_status = TRUE
GROUP BY category
ORDER BY rata_rata_harga DESC;
```

---

## Tingkat Medium (Kueri 4–7)

### 4. Analisis Kontribusi Pendapatan & Efektivitas Diskon per Kategori Pelanggan `[Medium]`

- **Pertanyaan Bisnis:** Kategori pelanggan mana saja yang menghasilkan total pembayaran berstatus `paid` melebihi Rp1.000.000, serta berapa rata-rata nominal diskon yang diberikan kepada masing-masing segmen?
- **Keputusan/Kebijakan yang Didukung:** Menilai efektivitas program diskon khusus sivitas akademika dan mitra ITS terhadap realisasi pendapatan bersih, sebagai dasar penyesuaian besaran diskon maupun penguatan kerja sama dengan fakultas/institusi.
- **Skrip SQL:**

```sql
SELECT
    c.customer_category,
    COUNT(r.id) AS jumlah_reservasi,
    SUM(p.amount) AS total_pendapatan_terbayar,
    ROUND(AVG(r.discount_amount), 2) AS rata_rata_diskon,
    ROUND(AVG(p.amount), 2) AS rata_rata_pembayaran
FROM customers c
INNER JOIN reservations r ON c.id = r.customer_id
INNER JOIN payments p ON r.id = p.reservation_id
WHERE p.payment_status = 'paid'
GROUP BY c.customer_category
HAVING SUM(p.amount) > 1000000
ORDER BY total_pendapatan_terbayar DESC;
```

---

### 5. Evaluasi Tingkat Okupansi dan Pendapatan Seluruh Unit Kamar `[Medium]`

- **Pertanyaan Bisnis:** Bagaimana perbandingan frekuensi pemesanan, total malam terjual, dan total pendapatan dari setiap unit kamar—termasuk kamar yang belum pernah dipesan sama sekali?
- **Keputusan/Kebijakan yang Didukung:** Mengidentifikasi kamar dengan permintaan tinggi untuk penerapan tarif dinamis (*dynamic pricing*) sekaligus mendeteksi unit yang belum laku (seperti kamar `202 Deluxe Twin`) agar dibuatkan paket promo atau evaluasi fasilitas.
- **Skrip SQL:**

```sql
SELECT
    rm.room_number,
    rm.room_type,
    rm.base_price,
    COUNT(rr.id) AS total_kali_dipesan,
    COALESCE(SUM(rr.number_of_nights), 0) AS total_malam_terjual,
    COALESCE(SUM(rr.subtotal), 0) AS total_pendapatan_kamar
FROM rooms rm
LEFT JOIN reservation_rooms rr ON rm.id = rr.room_id
GROUP BY rm.id, rm.room_number, rm.room_type, rm.base_price
ORDER BY total_pendapatan_kamar DESC, total_malam_terjual DESC;
```

---

### 6. Analisis Performa Penjualan Menu F&B dan Deteksi Menu Kurang Laku `[Medium]`

- **Pertanyaan Bisnis:** Menu makanan dan minuman apa saja yang menjadi penyumbang omzet F&B terbesar dan menu mana saja yang belum pernah terjual?
- **Keputusan/Kebijakan yang Didukung:** Menentukan prioritas pengadaan bahan baku untuk menu terlaris, merancang paket bundling sarapan/makan malam, serta mengevaluasi ulang resep, harga, atau ketersediaan menu yang belum menghasilkan penjualan.
- **Skrip SQL:**

```sql
SELECT
    m.name AS nama_menu,
    m.category,
    m.price AS harga_saat_ini,
    m.availability_status,
    COUNT(foi.id) AS frekuensi_dipesan,
    COALESCE(SUM(foi.quantity), 0) AS total_porsi_terjual,
    COALESCE(SUM(foi.subtotal), 0) AS total_omzet_menu
FROM menu_items m
LEFT JOIN food_order_items foi ON m.id = foi.menu_item_id
GROUP BY m.id, m.name, m.category, m.price, m.availability_status
ORDER BY total_omzet_menu DESC, total_porsi_terjual DESC;
```

---

### 7. Evaluasi Produktivitas Karyawan pada Penanganan Reservasi dan Pembayaran `[Medium]`

- **Pertanyaan Bisnis:** Karyawan aktif mana saja yang telah menangani minimal satu reservasi, berapa jumlah reservasi yang ditangani, dan berapa total nilai pembayaran berstatus `paid` dari reservasi tersebut?
- **Keputusan/Kebijakan yang Didukung:** Menjadi dasar evaluasi kinerja (*KPI*) staf *Front Office*, penjadwalan ulang *shift* pada periode ramai, serta penentuan pemberian insentif berbasis pencapaian transaksi terverifikasi.
- **Skrip SQL:**

```sql
SELECT
    e.employee_code,
    e.full_name AS nama_karyawan,
    e.position,
    COUNT(r.id) AS total_reservasi_ditangani,
    COALESCE(
        SUM(CASE WHEN p.payment_status = 'paid' THEN p.amount ELSE 0 END),
        0
    ) AS total_pembayaran_terkonfirmasi
FROM employees e
LEFT JOIN reservations r ON e.id = r.handled_by_employee_id
LEFT JOIN payments p ON r.id = p.reservation_id
WHERE e.employment_status = 'active'
GROUP BY e.id, e.employee_code, e.full_name, e.position
HAVING COUNT(r.id) >= 1
ORDER BY total_pembayaran_terkonfirmasi DESC;
```

---

## Tingkat Hard (Kueri 8–10)

### 8. Identifikasi Reservasi Bernilai Tinggi (*High-Value Bookings*) di Atas Rata-Rata `[Hard]`

- **Pertanyaan Bisnis:** Reservasi mana saja yang memiliki `grand_total` lebih tinggi daripada rata-rata seluruh reservasi penginapan, berapa selisihnya terhadap rata-rata, dan bagaimana status pembayaran *one-to-one*-nya?
- **Keputusan/Kebijakan yang Didukung:** Mengelompokkan tamu bernilai transaksi tinggi untuk diberikan layanan prioritas (*welcome amenity*, *early check-in*, atau program loyalitas *repeat guest*) guna mempertahankan retensi segmen paling menguntungkan.
- **Skrip SQL:**

```sql
SELECT
    r.reservation_code,
    c.full_name AS nama_pelanggan,
    c.customer_category,
    r.grand_total,
    ROUND((SELECT AVG(grand_total) FROM reservations), 2) AS rata_rata_reservasi,
    ROUND(
        r.grand_total - (SELECT AVG(grand_total) FROM reservations),
        2
    ) AS selisih_di_atas_rata_rata,
    p.payment_method,
    p.payment_status
FROM reservations r
INNER JOIN customers c ON r.customer_id = c.id
INNER JOIN payments p ON r.id = p.reservation_id
WHERE r.grand_total > (SELECT AVG(grand_total) FROM reservations)
ORDER BY r.grand_total DESC;
```

---

### 9. Rekapitulasi Bauran Pendapatan Terpadu (*Revenue Mix*) dari Kamar, F&B, dan Layanan Tambahan `[Hard]`

- **Pertanyaan Bisnis:** Berapa total transaksi, total pendapatan, rata-rata nilai per transaksi, dan persentase kontribusi masing-masing lini bisnis penginapan (Reservasi Kamar terbayar, F&B, dan Layanan Tambahan)?
- **Keputusan/Kebijakan yang Didukung:** Memberikan visibilitas penuh atas komposisi sumber pendapatan penginapan sehingga manajemen dapat menetapkan target *upselling* untuk lini non-kamar (F&B dan layanan tambahan) serta menyusun strategi paket bundling (*room + meal + airport shuttle*).
- **Skrip SQL:**

```sql
SELECT
    pendapatan.sumber_pendapatan,
    COUNT(*) AS jumlah_transaksi,
    COALESCE(SUM(pendapatan.nominal), 0) AS total_pendapatan,
    ROUND(AVG(pendapatan.nominal), 2) AS rata_rata_per_transaksi,
    ROUND(
        (SUM(pendapatan.nominal) * 100.0) / (
            SELECT
                COALESCE((SELECT SUM(amount) FROM payments WHERE payment_status = 'paid'), 0)
                + COALESCE((SELECT SUM(total_amount) FROM food_orders WHERE status <> 'cancelled'), 0)
                + COALESCE((SELECT SUM(subtotal) FROM reservation_services WHERE status <> 'cancelled'), 0)
        ),
        2
    ) AS persentase_kontribusi
FROM (
    SELECT 'Reservasi Kamar' AS sumber_pendapatan, p.amount AS nominal
    FROM payments p
    INNER JOIN reservations r ON p.reservation_id = r.id
    WHERE p.payment_status = 'paid'

    UNION ALL

    SELECT 'Makanan & Minuman (F&B)' AS sumber_pendapatan, fo.total_amount AS nominal
    FROM food_orders fo
    WHERE fo.status <> 'cancelled'

    UNION ALL

    SELECT 'Layanan Tambahan' AS sumber_pendapatan, rs.subtotal AS nominal
    FROM reservation_services rs
    WHERE rs.status <> 'cancelled'
) AS pendapatan
GROUP BY pendapatan.sumber_pendapatan
ORDER BY total_pendapatan DESC;
```

---

### 10. Analisis Total Belanja Keseluruhan (*Total Guest Spend*) per Reservasi Tanpa Duplikasi Baris `[Hard]`

- **Pertanyaan Bisnis:** Berapa total pengeluaran keseluruhan setiap tamu per reservasi jika menggabungkan tagihan kamar (*one-to-one* pada `payments`), pesanan F&B (`food_orders`), dan layanan tambahan (`reservation_services`), serta reservasi mana yang belum memanfaatkan fasilitas ekstra?
- **Keputusan/Kebijakan yang Didukung:** Memetakan nilai total belanja per tamu secara akurat (bebas *double-counting* akibat penggabungan relasi `1:N` paralel) agar manajemen dapat menargetkan penawaran *cross-selling* (seperti promo *laundry* atau paket makan) kepada tamu yang hanya memesan kamar saja.
- **Skrip SQL:**

```sql
SELECT
    r.reservation_code,
    c.full_name AS nama_pelanggan,
    c.customer_category,
    p.payment_status,
    p.amount AS tagihan_kamar,
    COALESCE((
        SELECT SUM(fo.total_amount)
        FROM food_orders fo
        WHERE fo.reservation_id = r.id
          AND fo.status <> 'cancelled'
    ), 0) AS tagihan_fnb,
    COALESCE((
        SELECT SUM(rs.subtotal)
        FROM reservation_services rs
        WHERE rs.reservation_id = r.id
          AND rs.status <> 'cancelled'
    ), 0) AS tagihan_layanan,
    p.amount
    + COALESCE((
        SELECT SUM(fo.total_amount)
        FROM food_orders fo
        WHERE fo.reservation_id = r.id
          AND fo.status <> 'cancelled'
    ), 0)
    + COALESCE((
        SELECT SUM(rs.subtotal)
        FROM reservation_services rs
        WHERE rs.reservation_id = r.id
          AND rs.status <> 'cancelled'
    ), 0) AS total_belanja_keseluruhan
FROM reservations r
INNER JOIN customers c ON r.customer_id = c.id
INNER JOIN payments p ON r.id = p.reservation_id
ORDER BY total_belanja_keseluruhan DESC;
```

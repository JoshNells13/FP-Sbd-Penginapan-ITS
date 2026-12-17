USE penginapan_its;

-- 1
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
    COALESCE(
        e.full_name,
        'Belum Ditangani (Booking Mandiri)'
    ) AS petugas_penangan
FROM
    reservations r
    INNER JOIN customers c ON r.customer_id = c.id
    INNER JOIN payments p ON r.id = p.reservation_id
    LEFT JOIN employees e ON r.handled_by_employee_id = e.id
ORDER BY r.booking_date DESC;

-- 2
SELECT
    room_number,
    room_type,
    floor,
    capacity,
    base_price,
    status
FROM rooms
WHERE
    status = 'available'
ORDER BY floor ASC, base_price ASC;

-- 3

SELECT
    category,
    COUNT(id) AS jumlah_menu_tersedia,
    ROUND(AVG(price), 2) AS rata_rata_harga
FROM menu_items
WHERE
    availability_status = TRUE
GROUP BY
    category
ORDER BY rata_rata_harga DESC;

-- 4
SELECT
    c.customer_category,
    COUNT(r.id) AS jumlah_reservasi,
    SUM(r.subtotal) AS total_harga_sebelum_diskon,
    SUM(r.discount_amount) AS total_pengurangan_diskon,
    SUM(
        r.subtotal - r.discount_amount
    ) AS total_setelah_pengurangan,
    ROUND(
        (
            SUM(r.discount_amount) * 100.0
        ) / SUM(r.subtotal),
        2
    ) AS persentase_pengurangan,
    SUM(p.amount) AS total_pendapatan_terbayar
FROM
    customers c
    INNER JOIN reservations r ON c.id = r.customer_id
    INNER JOIN payments p ON r.id = p.reservation_id
WHERE
    c.verification_status = 'verified'
    AND (
        c.customer_category LIKE '%ITS%'
        OR c.affiliation_detail LIKE '%ITS%'
    )
    AND p.payment_status = 'paid'
GROUP BY
    c.customer_category
HAVING
    SUM(r.discount_amount) > 0
ORDER BY total_pengurangan_diskon DESC;

-- 5
SELECT
    rm.room_number,
    rm.room_type,
    rm.base_price,
    COUNT(rr.id) AS total_kali_dipesan,
    COALESCE(SUM(rr.number_of_nights), 0) AS total_malam_terjual,
    COALESCE(SUM(rr.subtotal), 0) AS total_pendapatan_kamar
FROM
    rooms rm
    LEFT JOIN reservation_rooms rr ON rm.id = rr.room_id
GROUP BY
    rm.id,
    rm.room_number,
    rm.room_type,
    rm.base_price
ORDER BY
    total_pendapatan_kamar DESC,
    total_malam_terjual DESC;

-- 6
SELECT
    m.name AS nama_menu,
    m.category,
    m.price AS harga_saat_ini,
    m.availability_status,
    COUNT(foi.id) AS frekuensi_dipesan,
    COALESCE(SUM(foi.quantity), 0) AS total_porsi_terjual,
    COALESCE(SUM(foi.subtotal), 0) AS total_omzet_menu
FROM
    menu_items m
    LEFT JOIN food_order_items foi ON m.id = foi.menu_item_id
GROUP BY
    m.id,
    m.name,
    m.category,
    m.price,
    m.availability_status
ORDER BY
    total_omzet_menu DESC,
    total_porsi_terjual DESC;

-- 7
SELECT
    e.employee_code,
    e.full_name AS nama_karyawan,
    e.position,
    COUNT(r.id) AS total_reservasi_ditangani,
    COALESCE(
        SUM(
            CASE
                WHEN p.payment_status = 'paid' THEN p.amount
                ELSE 0
            END
        ),
        0
    ) AS total_pembayaran_terkonfirmasi
FROM
    employees e
    LEFT JOIN reservations r ON e.id = r.handled_by_employee_id
    LEFT JOIN payments p ON r.id = p.reservation_id
WHERE
    e.employment_status = 'active'
GROUP BY
    e.id,
    e.employee_code,
    e.full_name,
    e.position
HAVING
    COUNT(r.id) >= 1
ORDER BY
    total_pembayaran_terkonfirmasi DESC;

-- 8
SELECT
    r.reservation_code,
    c.full_name AS nama_pelanggan,
    c.customer_category,
    r.grand_total,
    ROUND(
        (
            SELECT AVG(grand_total)
            FROM reservations
        ),
        2
    ) AS rata_rata_reservasi,
    ROUND(
        r.grand_total - (
            SELECT AVG(grand_total)
            FROM reservations
        ),
        2
    ) AS selisih_di_atas_rata_rata,
    p.payment_method,
    p.payment_status
FROM
    reservations r
    INNER JOIN customers c ON r.customer_id = c.id
    INNER JOIN payments p ON r.id = p.reservation_id
WHERE
    r.grand_total > (
        SELECT AVG(grand_total)
        FROM reservations
    )
ORDER BY r.grand_total DESC;

-- 9
SELECT
    pendapatan.sumber_pendapatan,
    COUNT(*) AS jumlah_transaksi,
    COALESCE(SUM(pendapatan.nominal), 0) AS total_pendapatan,
    ROUND(AVG(pendapatan.nominal), 2) AS rata_rata_per_transaksi,
    ROUND(
        (
            SUM(pendapatan.nominal) * 100.0
        ) / (
            SELECT COALESCE(
                    (
                        SELECT SUM(amount)
                        FROM payments
                        WHERE
                            payment_status = 'paid'
                    ), 0
                ) + COALESCE(
                    (
                        SELECT SUM(total_amount)
                        FROM food_orders
                        WHERE
                            status <> 'cancelled'
                    ), 0
                ) + COALESCE(
                    (
                        SELECT SUM(subtotal)
                        FROM reservation_services
                        WHERE
                            status <> 'cancelled'
                    ), 0
                )
        ),
        2
    ) AS persentase_kontribusi
FROM (
        SELECT 'Reservasi Kamar' AS sumber_pendapatan, p.amount AS nominal
        FROM payments p
            INNER JOIN reservations r ON p.reservation_id = r.id
        WHERE
            p.payment_status = 'paid'
        UNION ALL
        SELECT 'Makanan & Minuman (F&B)' AS sumber_pendapatan, fo.total_amount AS nominal
        FROM food_orders fo
        WHERE
            fo.status <> 'cancelled'
        UNION ALL
        SELECT 'Layanan Tambahan' AS sumber_pendapatan, rs.subtotal AS nominal
        FROM reservation_services rs
        WHERE
            rs.status <> 'cancelled'
    ) AS pendapatan
GROUP BY
    pendapatan.sumber_pendapatan
ORDER BY total_pendapatan DESC;

-- 10
SELECT
    r.reservation_code,
    c.full_name AS nama_pelanggan,
    c.customer_category,
    p.payment_status,
    p.amount AS tagihan_kamar,
    COALESCE(
        (
            SELECT SUM(fo.total_amount)
            FROM food_orders fo
            WHERE
                fo.reservation_id = r.id
                AND fo.status <> 'cancelled'
        ),
        0
    ) AS tagihan_fnb,
    COALESCE(
        (
            SELECT SUM(rs.subtotal)
            FROM reservation_services rs
            WHERE
                rs.reservation_id = r.id
                AND rs.status <> 'cancelled'
        ),
        0
    ) AS tagihan_layanan,
    p.amount + COALESCE(
        (
            SELECT SUM(fo.total_amount)
            FROM food_orders fo
            WHERE
                fo.reservation_id = r.id
                AND fo.status <> 'cancelled'
        ),
        0
    ) + COALESCE(
        (
            SELECT SUM(rs.subtotal)
            FROM reservation_services rs
            WHERE
                rs.reservation_id = r.id
                AND rs.status <> 'cancelled'
        ),
        0
    ) AS total_belanja_keseluruhan
FROM
    reservations r
    INNER JOIN customers c ON r.customer_id = c.id
    INNER JOIN payments p ON r.id = p.reservation_id
ORDER BY total_belanja_keseluruhan DESC;
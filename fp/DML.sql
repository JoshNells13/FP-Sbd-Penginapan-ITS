USE penginapan_its;

-- 1. INSERT DATA CUSTOMERS
INSERT INTO
    customers (
        full_name,
        email,
        phone,
        identity_number,
        address,
        customer_category,
        affiliation_detail,
        verification_status
    )
VALUES (
        'Dr. Ir. Budi Santoso, M.T.',
        'budi.santoso@its.ac.id',
        '081234567890',
        '3578011205750001',
        'Jl. Teknik Kimia No. 12, Sukolilo, Surabaya',
        'Dosen/Tendik ITS',
        'Departemen Teknik Informatika - NIP 197505122000031002',
        'verified'
    ),
    (
        'Siti Aminah, S.T.',
        'siti.aminah@gmail.com',
        '081298765432',
        '3578044508920002',
        'Jl. Mulyosari Prima Utara II/15, Surabaya',
        'Alumni ITS',
        'Teknik Mesin Angkatan 2010',
        'verified'
    ),
    (
        'Andi Pratama Wijaya',
        'andi.wijaya@gmail.com',
        '085611223344',
        '3174051903980003',
        'Jl. Sudirman Kav. 45, Jakarta Selatan',
        'Umum',
        NULL,
        'verified'
    ),
    (
        'Prof. Dr. Hendra Gunawan',
        'hendra.gunawan@gmail.com',
        '081122334455',
        '3273021011680004',
        'Jl. Ganesha No. 10, Bandung',
        'Tamu Institusi',
        'Dosen Tamu / Keynote Speaker Seminar Nasional ITS',
        'verified'
    ),
    (
        'Rina Kartika Putri',
        'rina.putri01@gmail.com',
        '087855667788',
        '3515086207010005',
        'Perum Taman Pinang Indah Blok C4, Sidoarjo',
        'Umum',
        NULL,
        'unverified'
    );

-- 2. INSERT DATA EMPLOYEES
INSERT INTO
    employees (
        employee_code,
        full_name,
        email,
        phone,
        position,
        hire_date,
        employment_status
    )
VALUES (
        'EMP-001',
        'Ahmad Fauzi',
        'ahmad.fauzi@penginapan-its.ac.id',
        '081330011223',
        'Front Office Manager',
        '2022-03-01',
        'active'
    ),
    (
        'EMP-002',
        'Dewi Lestari',
        'dewi.lestari@penginapan-its.ac.id',
        '081330044556',
        'Receptionist',
        '2023-06-15',
        'active'
    ),
    (
        'EMP-003',
        'Rizky Ramadhan',
        'rizky.ramadhan@penginapan-its.ac.id',
        '081330077889',
        'F&B Staff',
        '2024-01-10',
        'active'
    ),
    (
        'EMP-004',
        'Nurul Hidayah',
        'nurul.hidayah@penginapan-its.ac.id',
        '081330099001',
        'Housekeeping & Service',
        '2023-09-20',
        'active'
    );

-- 3. INSERT DATA ROOMS
INSERT INTO
    rooms (
        room_number,
        room_type,
        description,
        capacity,
        base_price,
        floor,
        status
    )
VALUES (
        '101',
        'Standard Single',
        'Kamar single bed, AC, Wi-Fi kampus, meja kerja, kamar mandi dalam.',
        1,
        300000.00,
        1,
        'occupied'
    ),
    (
        '102',
        'Standard Twin',
        'Kamar dua single bed, AC, TV LED, Wi-Fi, cocok untuk peserta pelatihan.',
        2,
        400000.00,
        1,
        'available'
    ),
    (
        '201',
        'Deluxe Queen',
        'Kamar luas dengan queen bed, sofa santai, pembuat kopi/teh, balkon.',
        2,
        550000.00,
        2,
        'reserved'
    ),
    (
        '202',
        'Deluxe Twin',
        'Kamar luas dua tempat tidur, area kerja ergonomis, pemandangan taman ITS.',
        2,
        550000.00,
        2,
        'available'
    ),
    (
        '301',
        'Executive Suite',
        'Suite VIP ruang tamu terpisah, king bed, mini bar, fasilitas tamu kehormatan.',
        3,
        950000.00,
        3,
        'occupied'
    );

-- 4. INSERT DATA RESERVATIONS
INSERT INTO
    reservations (
        customer_id,
        handled_by_employee_id,
        reservation_code,
        booking_date,
        check_in_date,
        check_out_date,
        total_guests,
        subtotal,
        discount_amount,
        tax_amount,
        grand_total,
        status,
        notes
    )
VALUES (
        4,
        1,
        'RSV-202611-001',
        '2026-11-20 10:15:00',
        '2026-11-25',
        '2026-11-27',
        1,
        1900000.00,
        190000.00,
        188100.00,
        1898100.00,
        'checked_out',
        'Tamu VIP pembicara seminar Fakultas Teknologi Elektro'
    ),
    (
        1,
        2,
        'RSV-202612-002',
        '2026-12-05 14:30:00',
        '2026-12-07',
        '2026-12-10',
        2,
        1200000.00,
        180000.00,
        112200.00,
        1132200.00,
        'checked_in',
        'Kunjungan penelitian bersama'
    ),
    (
        3,
        2,
        'RSV-202612-003',
        '2026-12-08 08:20:00',
        '2026-12-15',
        '2026-12-17',
        2,
        1100000.00,
        0.00,
        121000.00,
        1221000.00,
        'confirmed',
        'Minta kamar lantai 2 dekat tangga'
    ),
    (
        5,
        NULL,
        'RSV-202612-004',
        '2026-12-08 08:50:00',
        '2026-12-20',
        '2026-12-21',
        1,
        300000.00,
        0.00,
        33000.00,
        333000.00,
        'pending',
        'Booking mandiri via web'
    );

-- 5. INSERT DATA RESERVATION_ROOMS
INSERT INTO
    reservation_rooms (
        reservation_id,
        room_id,
        price_per_night,
        number_of_nights,
        subtotal
    )
VALUES (
        1,
        5,
        950000.00,
        2,
        1900000.00
    ),
    (2, 1, 300000.00, 3, 900000.00),
    (2, 2, 300000.00, 1, 300000.00),
    (
        3,
        3,
        550000.00,
        2,
        1100000.00
    ),
    (4, 1, 300000.00, 1, 300000.00);

-- 6. INSERT DATA PAYMENTS
INSERT INTO
    payments (
        reservation_id,
        received_by_employee_id,
        payment_code,
        payment_method,
        amount,
        payment_date,
        payment_status,
        proof_of_payment
    )
VALUES (
        1,
        1,
        'PAY-202611-001',
        'Transfer Bank BNI',
        1898100.00,
        '2026-11-21 09:00:00',
        'paid',
        '/uploads/proofs/pay_001.jpg'
    ),
    (
        2,
        2,
        'PAY-202612-002',
        'QRIS',
        1132200.00,
        '2026-12-07 13:45:00',
        'paid',
        '/uploads/proofs/pay_002.png'
    ),
    (
        3,
        2,
        'PAY-202612-003',
        'Virtual Account Mandiri',
        1221000.00,
        '2026-12-08 08:40:00',
        'paid',
        '/uploads/proofs/pay_003.jpg'
    ),
    (
        4,
        NULL,
        'PAY-202612-004',
        'Transfer Bank BCA',
        333000.00,
        '2026-12-08 08:50:00',
        'pending',
        NULL
    );

-- 7. INSERT DATA MENU_ITEMS
INSERT INTO
    menu_items (
        name,
        category,
        description,
        price,
        availability_status
    )
VALUES (
        'Nasi Goreng Spesial ITS',
        'Main Course',
        'Nasi goreng bumbu rempah dengan ayam suwir, telur mata sapi, dan kerupuk.',
        35000.00,
        TRUE
    ),
    (
        'Rawon Daging Surabaya',
        'Main Course',
        'Sup daging sapi kuah kluwek khas Jawa Timur lengkap dengan tauge dan telur asin.',
        45000.00,
        TRUE
    ),
    (
        'Soto Ayam Lamongan',
        'Main Course',
        'Soto ayam kuah kuning dengan taburan koya gurih.',
        32000.00,
        TRUE
    ),
    (
        'Kopi Tubruk Robusta Jatim',
        'Beverage',
        'Kopi hitam murni pilihan dari perkebunan Jawa Timur.',
        15000.00,
        TRUE
    ),
    (
        'Es Teh Tarik',
        'Beverage',
        'Teh susu dingin kocok klasik.',
        18000.00,
        TRUE
    ),
    (
        'Pisang Goreng Keju Cokelat',
        'Snack',
        'Pisang kepok goreng krispi dengan parutan keju dan meses.',
        22000.00,
        FALSE
    );

-- 8. INSERT DATA FOOD_ORDERS
INSERT INTO
    food_orders (
        reservation_id,
        handled_by_employee_id,
        order_code,
        order_date,
        delivery_location,
        total_amount,
        status
    )
VALUES (
        1,
        3,
        'ORD-202611-001',
        '2026-11-25 19:15:00',
        'Kamar 301',
        60000.00,
        'delivered'
    ),
    (
        2,
        3,
        'ORD-202612-002',
        '2026-12-08 07:30:00',
        'Kamar 101',
        88000.00,
        'preparing'
    );

-- 9. INSERT DATA FOOD_ORDER_ITEMS
INSERT INTO
    food_order_items (
        food_order_id,
        menu_item_id,
        quantity,
        price,
        subtotal
    )
VALUES (1, 2, 1, 45000.00, 45000.00),
    (1, 4, 1, 15000.00, 15000.00),
    (2, 1, 2, 35000.00, 70000.00),
    (2, 5, 1, 18000.00, 18000.00);

-- 10. INSERT DATA SERVICES
INSERT INTO
    services (
        name,
        description,
        price,
        pricing_type,
        status
    )
VALUES (
        'Laundry Kiloan Express',
        'Layanan cuci kering setrika selesai dalam 6 jam.',
        25000.00,
        'per_kg',
        TRUE
    ),
    (
        'Antar Jemput Bandara Juanda',
        'Transportasi mobil penginapan dari/ke Bandara Internasional Juanda.',
        150000.00,
        'per_trip',
        TRUE
    ),
    (
        'Extra Bed',
        'Penambahan 1 kasur single lengkap dengan bantal dan selimut.',
        100000.00,
        'per_night',
        TRUE
    ),
    (
        'Sewa Ruang Rapat Kecil',
        'Ruang meeting kapasitas 10 orang lengkap dengan proyektor dan whiteboard.',
        250000.00,
        'per_hour',
        TRUE
    );

-- 11. INSERT DATA RESERVATION_SERVICES
INSERT INTO
    reservation_services (
        reservation_id,
        service_id,
        handled_by_employee_id,
        order_date,
        quantity,
        price,
        subtotal,
        status,
        notes
    )
VALUES (
        1,
        2,
        4,
        '2026-11-27 11:00:00',
        1,
        150000.00,
        150000.00,
        'completed',
        'Pengantaran ke Terminal 1 Juanda pukul 11.30 WIB'
    ),
    (
        2,
        1,
        4,
        '2026-12-08 08:15:00',
        3,
        25000.00,
        75000.00,
        'in_progress',
        '3 kg pakaian kerja, diambil dari kamar 101'
    );
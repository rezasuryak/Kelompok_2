-- UJIAN PRAKTIK BASIS DATA - KELOMPOK 2 | Demo CRUD MySQL/MariaDB
-- Jalankan per blok di phpMyAdmin. Cocokkan nama kolom dengan DESCRIBE dulu.
USE fasilitas_kampus;

-- 1. SELECT dengan relasi dan filter
SELECT l.id_laporan, l.deskripsi_kerusakan, f.nama_fasilitas,
       l.tingkat_urgensi, l.tanggal_lapor, pr.status_penanganan
FROM laporan l
JOIN fasilitas f ON f.id_fasilitas = l.id_fasilitas
LEFT JOIN perbaikan pr ON pr.id_laporan = l.id_laporan
WHERE l.tingkat_urgensi = 'Tinggi' AND l.deskripsi_kerusakan <> 'DATA UJI';

-- 2. INSERT (transaksi) + validasi relasi
START TRANSACTION;
INSERT INTO laporan (id_laporan, deskripsi_kerusakan, foto_bukti, tanggal_lapor, tingkat_urgensi, id_pengguna, id_fasilitas)
VALUES (9101, 'Lampu ruang kelas mati', NULL, NOW(), 'Sedang', 2, 2);
INSERT INTO perbaikan (id_laporan, id_perbaikan, tanggal_mulai, tanggal_selesai, biaya_jasa, status_penanganan, id_teknisi)
VALUES (9101, 1, NOW(), NULL, 50000, 'Diproses', 1);
COMMIT;

-- (a) harus ERROR 1452: fasilitas 9999 tidak ada
INSERT INTO laporan (id_laporan, deskripsi_kerusakan, foto_bukti, tanggal_lapor, tingkat_urgensi, id_pengguna, id_fasilitas)
VALUES (9102, 'Uji FK', NULL, NOW(), 'Sedang', 2, 9999);
-- (c) harus ERROR 1062: PK gabungan kembar
INSERT INTO perbaikan (id_laporan, id_perbaikan, tanggal_mulai, tanggal_selesai, biaya_jasa, status_penanganan, id_teknisi)
VALUES (9101, 1, NOW(), NULL, 1000, 'Diproses', 1);

-- 3. UPDATE terkendali (WHERE pada PK)
UPDATE laporan SET tingkat_urgensi = 'Tinggi' WHERE id_laporan = 9101;
UPDATE perbaikan SET status_penanganan = 'Selesai', tanggal_selesai = NOW()
WHERE id_laporan = 9101 AND id_perbaikan = 1;

-- 4. DELETE terkendali (aman: dalam transaksi, uji RESTRICT lalu ROLLBACK)
START TRANSACTION;
DELETE FROM gedung WHERE id_gedung = 1;   -- harus ERROR 1451 bila RESTRICT aktif
ROLLBACK;
DELETE FROM laporan WHERE id_laporan = 9101;  -- perbaikan ikut terhapus (CASCADE)
SELECT COUNT(*) FROM laporan;   -- kembali 302

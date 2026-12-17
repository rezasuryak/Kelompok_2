| Lingkup penggunaan | Aplikasi web, sistem informasi akademik dan administrasi, e-commerce skala kecil sampai menengah | Analitik data, sistem keuangan, aplikasi data kompleks atau geospasial | Katalog produk, log, CMS, profil pengguna aplikasi seluler |
USE fasilitas_kampus;
-- ====================================================================
-- MODUL 11 - 11.5 NOMOR 2: SCRIPT PENYIMPANAN JSON DAN HASIL INSERT, SELECT, UPDATE, DELETE ATRIBUT
-- ====================================================================
-- Berkas ini mandiri dan aman dijalankan walau 11.3 Nomor 2 sudah dikerjakan.
-- Salin SATU blok, jalankan di tab SQL phpMyAdmin, screenshot, lalu lanjut.
-- Blok bertanda ERROR sengaja gagal. Blok bertanda SATU KALI GO dijalankan utuh.
-- ----- BLOK 1 | Script penyimpanan JSON: tambah kolom (aman dijalankan ulang)
ALTER TABLE fasilitas
  ADD COLUMN IF NOT EXISTS spesifikasi JSON NULL;
-- ----- BLOK 2 | INSERT/penyimpanan: AC
UPDATE fasilitas
SET spesifikasi = '{
    "merek": "Daikin",
    "daya_pk": 1.5,
    "jenis_freon": "R32",
    "tegangan": "220V"
}'
WHERE kode_qr = 'QR-001';
-- ----- BLOK 3 | INSERT/penyimpanan: Proyektor
UPDATE fasilitas
SET spesifikasi = '{
    "merek": "Epson",
    "lumens": 3600,
    "resolusi": "1920x1080",
    "input": ["HDMI", "VGA"]
}'
WHERE kode_qr = 'QR-002';
-- ----- BLOK 4 | INSERT/penyimpanan: Komputer (aman dijalankan ulang)
INSERT INTO fasilitas (nama_fasilitas, kode_qr, id_ruangan, spesifikasi)
SELECT 'Komputer', 'QR-003', id_ruangan,
       '{
    "ram": "16GB",
    "storage": "512GB SSD",
    "prosesor": "Intel Core i5",
    "ukuran_layar": "24 inch"
}'
FROM ruangan
WHERE nama_ruangan = 'Lab Komputer 1'
  AND NOT EXISTS (SELECT 1 FROM fasilitas WHERE kode_qr = 'QR-003');
-- ----- BLOK 5 | Bukti INSERT
SELECT id_fasilitas, nama_fasilitas, kode_qr, spesifikasi
FROM fasilitas
WHERE spesifikasi IS NOT NULL;
-- ----- BLOK 6 | SELECT: membaca atribut JSON
SELECT nama_fasilitas,
       JSON_EXTRACT(spesifikasi, '$.merek') AS merek,
       JSON_EXTRACT(spesifikasi, '$.ram') AS ram,
       JSON_EXTRACT(spesifikasi, '$.lumens') AS lumens
FROM fasilitas
WHERE spesifikasi IS NOT NULL;
-- ----- BLOK 7 | UPDATE: mengubah atribut (RAM menjadi 32GB)
UPDATE fasilitas
SET spesifikasi = JSON_SET(spesifikasi, '$.ram', '32GB')
WHERE kode_qr = 'QR-003';
-- ----- BLOK 8 | UPDATE: menambah atribut (garansi AC)
UPDATE fasilitas
SET spesifikasi = JSON_SET(spesifikasi, '$.garansi', '2 tahun')
WHERE kode_qr = 'QR-001';
-- ----- BLOK 9 | Bukti UPDATE (ram 32GB dan garansi muncul)
SELECT nama_fasilitas, spesifikasi FROM fasilitas WHERE kode_qr IN ('QR-001', 'QR-003');
-- ----- BLOK 10 | DELETE atribut JSON: menghapus garansi
UPDATE fasilitas
SET spesifikasi = JSON_REMOVE(spesifikasi, '$.garansi')
WHERE kode_qr = 'QR-001';
-- ----- BLOK 11 | Bukti DELETE atribut (garansi hilang)
SELECT nama_fasilitas, spesifikasi FROM fasilitas WHERE kode_qr = 'QR-001';

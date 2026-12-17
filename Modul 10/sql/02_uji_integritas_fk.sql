-- Modul 10: Pengujian integritas referensial
USE fasilitas_kampus;

-- UJI 1: id_gedung 999 diasumsikan tidak tersedia.
-- Hasil yang diharapkan: ditolak oleh FOREIGN KEY (error MySQL/MariaDB #1452).
-- Jalankan terpisah agar mudah melihat pesan error.
INSERT INTO ruangan (id_gedung, nama_ruangan)
VALUES (999, 'Uji FK - gedung tidak tersedia');

-- UJI 2: gedung dengan id_gedung = 1 diasumsikan masih memiliki ruangan.
-- Hasil yang diharapkan jika FK memakai ON DELETE RESTRICT: penghapusan ditolak.
-- Jalankan terpisah.
DELETE FROM gedung
WHERE id_gedung = 1;

-- Periksa definisi relasi tabel untuk memastikan aturan FK.
SHOW CREATE TABLE gedung;
SHOW CREATE TABLE ruangan;
SHOW CREATE TABLE perbaikan;

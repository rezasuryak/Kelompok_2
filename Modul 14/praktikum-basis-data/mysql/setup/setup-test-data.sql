-- Database uji (data proyek asli tidak diubah)
CREATE DATABASE fasilitas_uji;
USE fasilitas_uji;

CREATE TABLE laporan LIKE fasilitas_kampus.laporan;
CREATE TABLE perbaikan LIKE fasilitas_kampus.perbaikan;
CREATE TABLE pemakaian_suku_cadang LIKE fasilitas_kampus.pemakaian_suku_cadang;

INSERT INTO laporan SELECT * FROM fasilitas_kampus.laporan;
INSERT INTO perbaikan SELECT * FROM fasilitas_kampus.perbaikan;
INSERT INTO pemakaian_suku_cadang SELECT * FROM fasilitas_kampus.pemakaian_suku_cadang;

-- Tambah 20.000 data uji (jalankan sekali saja)
INSERT INTO laporan (id_laporan, deskripsi_kerusakan, foto_bukti, tanggal_lapor,
                     tingkat_urgensi, id_pengguna, id_fasilitas)
SELECT seq, 'DATA UJI', NULL, '2026-01-01' + INTERVAL (seq % 365) DAY,
       IF(seq % 20 = 0, 'Tinggi', IF(seq % 3 = 0, 'Sedang', 'Rendah')), 1, 1
FROM seq_1000_to_20999;

INSERT INTO perbaikan (id_laporan, id_perbaikan, tanggal_mulai, tanggal_selesai,
                       biaya_jasa, status_penanganan, id_teknisi)
SELECT seq, 1, '2026-01-01' + INTERVAL (seq % 365) DAY, NULL, 50000, 'Diproses', 1
FROM seq_1000_to_20999;

ANALYZE TABLE laporan, perbaikan, pemakaian_suku_cadang;

-- Modul 10: Tabel simulasi untuk pengujian performa tanggal
-- Jalankan hanya jika tabel laporan_simulasi belum ada.
-- Sesuaikan FK id_pengguna/id_fasilitas dengan skema database kelompok
-- bila ingin menambahkan constraint referensial.

USE fasilitas_kampus;

CREATE TABLE IF NOT EXISTS laporan_simulasi (
    id_laporan INT NOT NULL AUTO_INCREMENT,
    id_pengguna INT NOT NULL,
    id_fasilitas INT NOT NULL,
    tanggal_lapor DATETIME NOT NULL,
    tingkat_urgensi ENUM('Rendah', 'Sedang', 'Tinggi') NOT NULL,
    PRIMARY KEY (id_laporan)
) ENGINE=InnoDB;

-- Cek jumlah data setelah proses pengisian data simulasi.
SELECT COUNT(*) AS jumlah_baris
FROM laporan_simulasi;

-- Contoh query rentang tanggal yang digunakan dalam pengujian.
SELECT id_laporan, id_pengguna, tanggal_lapor, tingkat_urgensi
FROM laporan_simulasi
WHERE tanggal_lapor >= '2026-10-01'
  AND tanggal_lapor <  '2026-11-01';

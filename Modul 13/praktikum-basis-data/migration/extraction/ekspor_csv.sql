-- Ekspor 4 tabel terpilih ke CSV (phpMyAdmin: Export > CSV, atau hasil query ini).
-- Nama kolom disusun dari laporan; sesuaikan bila skema asli berbeda.
SELECT id_laporan, deskripsi_kerusakan, foto_bukti, tanggal_lapor, tingkat_urgensi,
       id_pengguna, id_fasilitas FROM laporan;                       -- laporan.csv
SELECT id_perbaikan, id_laporan, tanggal_mulai, tanggal_selesai, biaya_jasa,
       status_penanganan, id_teknisi FROM perbaikan;                 -- perbaikan.csv
SELECT id_laporan, id_perbaikan, id_suku_cadang, jumlah, harga_saat_pakai
       FROM pemakaian_suku_cadang;                                   -- pemakaian_suku_cadang.csv
SELECT id_penilaian, id_laporan, rating, komentar, tanggal_penilaian
       FROM penilaian;                                               -- penilaian.csv

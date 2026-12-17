-- Modul 9: Query sesudah denormalisasi
-- Membaca tabel rekap tanpa JOIN dan tanpa fungsi agregasi.
USE fasilitas_kampus;

SELECT
    id_gedung,
    total_laporan,
    jml_menunggu,
    jml_diproses,
    jml_selesai,
    terakhir_diperbarui
FROM rekap_laporan_gedung
ORDER BY id_gedung;

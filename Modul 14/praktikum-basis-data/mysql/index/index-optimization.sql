USE fasilitas_uji;
CREATE INDEX idx_laporan_urgensi_tanggal
ON laporan(tingkat_urgensi, tanggal_lapor);
ANALYZE TABLE laporan;

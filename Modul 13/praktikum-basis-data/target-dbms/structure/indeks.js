use("Fasilitas_kampus_mongo");
db.Laporan_kampus.createIndex({ tingkat_urgensi: 1, tanggal_lapor: -1 });

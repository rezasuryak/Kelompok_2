// Tandai data uji
use("Fasilitas_kampus_mongo");
db.Laporan_kampus.updateMany(
  { deskripsi_kerusakan: "DATA UJI" },
  { $set: { data_uji: true } }
);
print("Dokumen data_uji: " + db.Laporan_kampus.countDocuments({ data_uji: true })); // 300

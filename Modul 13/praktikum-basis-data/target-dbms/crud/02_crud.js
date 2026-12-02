// Operasi CRUD pada koleksi Laporan_kampus
use("Fasilitas_kampus_mongo");

// CREATE
db.Laporan_kampus.insertOne({
  id_laporan: 9001, deskripsi_kerusakan: "Lampu ruang kelas mati",
  foto_bukti: null, tanggal_lapor: new Date(), tingkat_urgensi: "Sedang",
  id_pengguna: 2, id_fasilitas: 2, perbaikan: [], penilaian: null
});
print("Setelah create: " + db.Laporan_kampus.countDocuments({})); // 303

// READ
printjson(db.Laporan_kampus.find({ id_laporan: 9001 }).toArray());

// UPDATE
db.Laporan_kampus.updateOne({ id_laporan: 9001 }, { $set: { tingkat_urgensi: "Tinggi" } });
db.Laporan_kampus.updateOne({ id_laporan: 9001 }, {
  $push: { perbaikan: {
    id_perbaikan: 1, tanggal_mulai: new Date(), tanggal_selesai: null,
    biaya_jasa: 50000, status_penanganan: "Diproses", id_teknisi: 1,
    pemakaian_suku_cadang: [{ id_suku_cadang: 1, jumlah: 1, harga_saat_pakai: 25000 }]
  } }
});
db.Laporan_kampus.updateOne({ id_laporan: 9001 }, {
  $set: { penilaian: { id_penilaian: 99, rating: 4,
          komentar: "Cukup cepat", tanggal_penilaian: new Date() } }
});

// DELETE
db.Laporan_kampus.deleteOne({ id_laporan: 9001 });
print("Setelah delete: " + db.Laporan_kampus.countDocuments({})); // 302

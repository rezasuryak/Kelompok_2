// Jalankan dari folder utama repository: mongosh target-db/crud.js
const k = db.getSiblingDB("Fasilitas_kampus_mongo").Laporan_kampus;
const id = 999001;
if (k.countDocuments({ id_laporan: id }) > 0) throw new Error("id_laporan 999001 sudah ada, periksa dulu");

print("SELECT");
printjson(k.find(
  { tingkat_urgensi: "Tinggi", "perbaikan.status_penanganan": "Diproses" },
  { _id: 0, id_laporan: 1, deskripsi_kerusakan: 1, tingkat_urgensi: 1, "perbaikan.status_penanganan": 1 }
).toArray());

print("INSERT");
printjson(k.insertOne({
  id_laporan: id, deskripsi_kerusakan: "Proyektor tidak menyala", foto_bukti: null,
  tanggal_lapor: new Date(), tingkat_urgensi: "Sedang", id_pengguna: 1, id_fasilitas: 1,
  perbaikan: [{ id_perbaikan: 1, tanggal_mulai: new Date(), tanggal_selesai: null, biaya_jasa: 50000,
    status_penanganan: "Diproses", id_teknisi: 1, pemakaian_suku_cadang: [] }],
  penilaian: null
}));
printjson(k.findOne({ id_laporan: id }));

print("UPDATE");
printjson(k.updateOne(
  { id_laporan: id, "perbaikan.id_perbaikan": 1 },
  { $set: { "perbaikan.$.status_penanganan": "Selesai", "perbaikan.$.tanggal_selesai": new Date() } }
));
printjson(k.findOne({ id_laporan: id }));

print("DELETE");
printjson(k.deleteOne({ id_laporan: id }));
printjson(k.findOne({ id_laporan: id }));

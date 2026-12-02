// Query workload A sampai F
use("Fasilitas_kampus_mongo");

// A. Satu laporan lengkap tanpa JOIN
printjson(db.Laporan_kampus.findOne({ id_laporan: 2 }));

// B. Filter multi-kondisi (hasil: laporan ID 1)
printjson(db.Laporan_kampus.find({
  data_uji: { $ne: true }, tingkat_urgensi: "Tinggi",
  tanggal_lapor: { $gte: ISODate("2026-11-01") }
}).toArray());

// C. Array bertingkat (hasil: laporan ID 1)
printjson(db.Laporan_kampus.find({ "perbaikan.status_penanganan": "Diproses" }).toArray());
printjson(db.Laporan_kampus.find({ "perbaikan.pemakaian_suku_cadang.id_suku_cadang": 1 }).toArray());

// D. Total biaya per perbaikan (laporan 1 = 540000, laporan 2 = 100000)
printjson(db.Laporan_kampus.aggregate([
  { $unwind: "$perbaikan" },
  { $addFields: { biaya_suku_cadang: { $sum: { $map: {
      input: "$perbaikan.pemakaian_suku_cadang", as: "s",
      in: { $multiply: ["$$s.jumlah", "$$s.harga_saat_pakai"] } } } } } },
  { $project: { _id: 0, id_laporan: 1,
      id_perbaikan: "$perbaikan.id_perbaikan",
      biaya_jasa: "$perbaikan.biaya_jasa", biaya_suku_cadang: 1,
      total_biaya: { $add: ["$perbaikan.biaya_jasa", "$biaya_suku_cadang"] } } }
]).toArray());

// E. Jumlah laporan per urgensi (Rendah 300, Tinggi 1, Sedang 1)
printjson(db.Laporan_kampus.aggregate([
  { $group: { _id: "$tingkat_urgensi", total: { $sum: 1 } } }
]).toArray());

// F. Indeks dan explain (sebelum: COLLSCAN, sesudah: IXSCAN)
// Filter "Rendah" adalah asumsi; sesuaikan dengan query yang dipakai pada Gambar 15.
const q = { tingkat_urgensi: "Rendah" };
printjson(db.Laporan_kampus.find(q).sort({ tanggal_lapor: -1 }).explain("executionStats").executionStats);
db.Laporan_kampus.createIndex({ tingkat_urgensi: 1, tanggal_lapor: -1 });
printjson(db.Laporan_kampus.find(q).sort({ tanggal_lapor: -1 }).explain("executionStats").executionStats);

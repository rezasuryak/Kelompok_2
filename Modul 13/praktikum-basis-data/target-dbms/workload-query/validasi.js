// Validasi jumlah data (bandingkan dengan mysql/source-schema-and-data/validasi_count.sql)
use("Fasilitas_kampus_mongo");
const n = (p) => db.Laporan_kampus.aggregate([...p, { $count: "n" }]).toArray()[0]?.n ?? 0;
print("Laporan               : " + db.Laporan_kampus.countDocuments({}) + " (MySQL: 302)");
print("Perbaikan             : " + n([{ $unwind: "$perbaikan" }]) + " (MySQL: 2)");
print("Pemakaian suku cadang : " + n([{ $unwind: "$perbaikan" }, { $unwind: "$perbaikan.pemakaian_suku_cadang" }]) + " (MySQL: 2)");
print("Penilaian             : " + n([{ $match: { penilaian: { $ne: null } } }]) + " (MySQL: 1)");
// ID laporan unik: hasil harus kosong
printjson(db.Laporan_kampus.aggregate([
  { $group: { _id: "$id_laporan", n: { $sum: 1 } } }, { $match: { n: { $gt: 1 } } }
]).toArray());

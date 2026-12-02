"""Transformasi 4 CSV hasil ekspor MySQL menjadi laporan_kampus_mongodb.json (1 dokumen per laporan).

Pemakaian:  python csv_ke_json.py <folder_csv> <output.json>
Output memakai Extended JSON ({"$date": ...}) agar tipe Date terbaca saat impor di Compass.
Kunci pencocokan perbaikan/suku cadang: (id_laporan, id_perbaikan), karena id_perbaikan tidak unik global.
"""
import csv, json, sys
from collections import defaultdict
from datetime import datetime
from pathlib import Path

def tgl(v):
    if v in (None, "", "NULL"):
        return None
    return {"$date": datetime.strptime(v, "%Y-%m-%d %H:%M:%S").strftime("%Y-%m-%dT%H:%M:%SZ")}

def num(v, cast=float):
    return None if v in (None, "", "NULL") else cast(v)

def baca(path):
    with open(path, newline="", encoding="utf-8") as f:
        return list(csv.DictReader(f))

def main(folder, out):
    d = Path(folder)
    suku = defaultdict(list)
    for r in baca(d / "pemakaian_suku_cadang.csv"):
        suku[(r["id_laporan"], r["id_perbaikan"])].append({
            "id_suku_cadang": int(r["id_suku_cadang"]),
            "jumlah": int(r["jumlah"]),
            "harga_saat_pakai": num(r["harga_saat_pakai"]),
        })
    perb = defaultdict(list)
    for r in baca(d / "perbaikan.csv"):
        perb[r["id_laporan"]].append({
            "id_perbaikan": int(r["id_perbaikan"]),
            "tanggal_mulai": tgl(r["tanggal_mulai"]),
            "tanggal_selesai": tgl(r["tanggal_selesai"]),
            "biaya_jasa": num(r["biaya_jasa"]),
            "status_penanganan": r["status_penanganan"],
            "id_teknisi": num(r["id_teknisi"], int),
            "pemakaian_suku_cadang": suku[(r["id_laporan"], r["id_perbaikan"])],
        })
    nilai = {r["id_laporan"]: {
        "id_penilaian": int(r["id_penilaian"]),
        "rating": int(r["rating"]),
        "komentar": r["komentar"],
        "tanggal_penilaian": tgl(r["tanggal_penilaian"]),
    } for r in baca(d / "penilaian.csv")}

    docs = []
    for r in baca(d / "laporan.csv"):
        i = r["id_laporan"]
        docs.append({
            "id_laporan": int(i),
            "deskripsi_kerusakan": r["deskripsi_kerusakan"],
            "foto_bukti": None,  # seluruhnya NULL, tidak dimigrasikan
            "tanggal_lapor": tgl(r["tanggal_lapor"]),
            "tingkat_urgensi": r["tingkat_urgensi"],
            "id_pengguna": int(r["id_pengguna"]),
            "id_fasilitas": int(r["id_fasilitas"]),
            "perbaikan": perb.get(i, []),
            "penilaian": nilai.get(i),
        })
    with open(out, "w", encoding="utf-8") as f:
        json.dump(docs, f, ensure_ascii=False, indent=2)
    print(f"{len(docs)} dokumen ditulis ke {out}")

if __name__ == "__main__":
    main(sys.argv[1], sys.argv[2])

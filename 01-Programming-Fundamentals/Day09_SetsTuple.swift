//
//  Day9_SetsTuple.swift
//  
//
//  Created by Kurnia Ismi Sholihati on 09/12/26.
//
import Foundation

var minatUserA: Set<String> = ["Swift", "UI/UX", "Fotografi", "Swift"]
var minatUserB: Set<String> = ["UI/UX", "Musik", "Fotografi", "Travelling"]

minatUserA.insert("Kopi")
let minatSama = minatUserA.intersection(minatUserB) // mencari kesamaan dari 2 variable

print("Jumlah minat unik user A: \(minatUserA.count)")
print("Minat yang cocok: \(minatSama)")

func hitungStatistikNilai(daftar: [Int]) -> (tertinggi: Int, terendah: Int) {
    var maxNilai = daftar[0]
    var minNilai = daftar[0]
    
    for nilai in daftar {
        if nilai > maxNilai { maxNilai = nilai }
        if nilai < minNilai { minNilai = nilai }
    }
    return (maxNilai, minNilai)
}

let hasil = hitungStatistikNilai(daftar: [75, 92, 60, 88])
print("Nilai Tertinggi: \(hasil.tertinggi), Terendah: \(hasil.terendah)")

// hads-on practice

let syaratDokumen: Set<String> = ["KTP", "NPWP", "Slip Gaji", "Rekening Koran"]
let dokumenTerkumpul: Set<String> =  ["KTP", "Slip Gaji"]

let dokumenKurang = syaratDokumen.subtracting(dokumenTerkumpul)
print("Dokumen yang belum dilengkapi: \(dokumenKurang)")

let koordinatKantor = (latititude: -6.2088, longitude: 106.8456)
let (lat, lon) = koordinatKantor

print("lokasi: \(lat), \(lon)")

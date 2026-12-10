//
//  Day7_Arrays.swift
//  
//
//  Created by Kurnia Ismi Sholihati on 08/12/26.
//
import Foundation

// code walkthrough

var daftarTugas: [String] = ["Belajar Swift", "Latihan Xcode", "Revisi Proposal"]

daftarTugas.append("Belajar Etiket")
daftarTugas.insert("Membaca Al-Qur'an", at: 0)

let tugasPertama = daftarTugas[0] // membaca al qur'an
print("Prioritas Utama: \(tugasPertama)")

daftarTugas[1] = "Belajar Array"

let tugasSelesai = daftarTugas.remove(at: 2)
print("Selesai dikerjakan: \(tugasSelesai)")

if !daftarTugas.isEmpty {
    print("Sisa tugas (\(daftarTugas.count) item): ")
    
    for tugas in daftarTugas {
        print("- \(tugas)")
    }
}

// hands-on practice

let nilaiUjian: [Int] = [85, 90, 78, 92, 88]
var totalNilai = 0

for nilai in nilaiUjian {
    totalNilai += nilai
}

let rataRata = Double(totalNilai) / Double(nilaiUjian.count)
print("Jumlah peserta: \(nilaiUjian.count)")
print("Rata-rata kelas: \(rataRata)")

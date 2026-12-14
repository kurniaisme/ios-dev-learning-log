//
//  MiniChallenge8.swift
//  
//
//  Created by Kurnia Ismi Sholihati on 09/12/26.
//
import Foundation

var nilaiSiswa: [String: Int] = [
    "Andi": 85,
    "Budi": 90,
    "Citra": 78
]

// Tujuan: Menghapus data "Budi" karena pindah sekolah
nilaiSiswa["Budi"] = nil
print(nilaiSiswa)

//
//  CaseStudy2.swift
//  
//
//  Created by Kurnia Ismi Sholihati on 01/12/26.
//

import Foundation

let namaPeserta = "Kurnia Ismi Sholihati"
let nilaiTeori = 85
let bobotTeori: Double = 0.4
let nilaiPraktik = 90
let bobotPraktik: Double = 0.6
let statusKelulusan: Bool = true
var hitungNilaiAkhir = (Double(nilaiTeori) * bobotTeori) + (Double(nilaiPraktik) * bobotPraktik)
print("Nama Peserta: \(namaPeserta)")
print("Nilai Akhir : \(hitungNilaiAkhir)")
print("Status      : \(statusKelulusan)")

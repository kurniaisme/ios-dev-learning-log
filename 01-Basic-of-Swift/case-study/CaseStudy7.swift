//
//  CaseStudy7.swift
//  
//
//  Created by Kurnia Ismi Sholihati on 08/12/26.
//
import Foundation

var riwayatPengeluaran: [Int] = [25000, 120000, 15000, 85000, 40000]
riwayatPengeluaran.append(60000)

func hitungTotalPengeluaran(daftar: [Int]) -> Int {
    var jumlahPengeluaran = 0
    for pengeluaran in daftar {
        jumlahPengeluaran += pengeluaran
    }
    return jumlahPengeluaran
}

func cetakPengeluaranBesar(daftar: [Int], batasNominal: Int) -> [Int] {
    if daftar.isEmpty {
        return []
    }
    var filterPengeluaran: [Int] = []
    for pengeluaranBesar in daftar {
        if pengeluaranBesar > batasNominal {
            filterPengeluaran.append(pengeluaranBesar)
        }
    }
    return filterPengeluaran
}
let hitungTotal = hitungTotalPengeluaran(daftar: riwayatPengeluaran)
let cetakTotal = cetakPengeluaranBesar(daftar: riwayatPengeluaran, batasNominal: 50000)

if riwayatPengeluaran.isEmpty {
    print("Riwayat pengeluaran masih kosong.")
} else {
    print("Total Pengeluaran: \(hitungTotal)")
    print("Pengeluaran Besar: \(cetakTotal)")
}

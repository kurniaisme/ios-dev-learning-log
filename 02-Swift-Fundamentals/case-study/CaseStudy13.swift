//
//  CaseStudy13.swift
//  
//
//  Created by Kurnia Ismi Sholihati on 16/12/26.
//
import Foundation

let transaksiMentah: [Int] = [50000, -5000, 120000, 0, 200000, 35000]
let transaksiValid: [Int] = transaksiMentah.filter { $0 > 0 }
let pendapatanBersih: [Int] = transaksiValid.map { $0 - 2000 }

func prosesLaporan(judul: String, data: [Int], saatSelesai: (Int) -> Void) {
    print("--- Laporan Keuangan Sriwijaya Mart ---")
    print("Bulan: \(judul)")
    print("---------------------------------------")
    var totalPenjumlahan = 0
    for pemasukan in data {
        totalPenjumlahan += pemasukan
    }
    saatSelesai(totalPenjumlahan)
}

prosesLaporan(judul: "Desember 2026", data: pendapatanBersih) { laporan in
    print("Total pendapatan bersih bulan ini: \(laporan)")
}


//
//  CaseStudy5.swift
//  
//
//  Created by Kurnia Ismi Sholihati on 07/12/26.
//

import Foundation

let targetHargaLaptop: Int = 15000000
var tabunganSaatIni: Int = 2000000
let setoranBulanan: Int = 2500000
var jumlahBulan: Int = 0
let bungaTabungan: Int = 100000

while tabunganSaatIni < targetHargaLaptop {
    jumlahBulan += 1
    tabunganSaatIni += setoranBulanan
    print("Saldo terakhir terkumpul bulan ke-\(jumlahBulan) sebesar \(tabunganSaatIni)")
    if jumlahBulan % 3 == 0 {
        tabunganSaatIni += bungaTabungan
        print("Selamat Anda mendapatkan bonus Rp 100,000")
    }
}
if tabunganSaatIni >= targetHargaLaptop {
    print("Target terpenuhi, saldo saat ini: \(tabunganSaatIni)")
}

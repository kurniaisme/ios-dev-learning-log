//
//  Day4_ConditionalStatements.swift
//  
//
//  Created by Kurnia Ismi Sholihati on 06/12/26.
//

import Foundation

// code walkthrough

let suhuBaterai = 42

if suhuBaterai >= 45 {
    print("Peringatan: suhu terlalu panans!")
} else if suhuBaterai >= 35 {
    print("Suhu hangat")
} else {
    print("Suhu optimal")
}

let kodeStatus = 404

switch kodeStatus {
case 200:
    print("sukses memuat data")
case 401, 403:
    print("akses ditolak, silahkan login ulang")
case 404:
    print("halaman tidak ditemukan")
default:
    print("terjadi kesalahan jaringan tidak dikenal")
}

// hands-on practice

let skorAkhir = 82

switch skorAkhir {
case 90...100:
    print("Predikat: A")
case 80..<90:
    print("Predikat: B")
case 70..<80:
    print("Predikat: C")
case 60..<70:
    print("Predikat: D")
default:
    print("Eror: Skor di luar rentang valid")
}

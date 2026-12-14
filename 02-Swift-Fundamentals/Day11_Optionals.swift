//
//  Day11_Optionals.swift
//  
//
//  Created by Kurnia Ismi Sholihati on 12/12/26.
//
import Foundation

let namaDepan: String = "Kurnia"
var namaTengah: String? = nil
var skorKuis: Int? = 95

let teksNamaTengah = namaTengah ?? "-"
print("Nama: \(namaDepan) (\(teksNamaTengah))")

if let nilai = skorKuis {
    let nilaiBonus = nilai + 5
    print("Skor akhir setelah bonus: \(nilaiBonus)")
} else {
    print("Peserta belum mengerjakan kuis")
}

skorKuis = nil
if let skorKuis {
    print("Skor: \(skorKuis)")
} else {
    print("Skor saat ini kosong (nil).")
}

// Hands-on Practice
var saldoVoucher: Int? = 25000
let hargaMinuman = 30000

let potongan = saldoVoucher ?? 0
print("Total bayar dengan (??) : \(hargaMinuman - potongan)")

if let voucher = saldoVoucher {
    print("Total bayar dengan (if let) : \(hargaMinuman - voucher)")
}

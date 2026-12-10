//
//  Day3_Operators.swift
//
//
//  Created by Kurnia Ismi Sholihati on 06/12/26.
//

import Foundation

// code walktrhough
var saldoRekening = 500000
let nominalTransfer = 150000
let akunTerverifikasi = true
let akunDiblokir = false

// 1. pengecekan syarat
let saldoCukup = saldoRekening >= nominalTransfer
let statusAkunAman = akunTerverifikasi && !akunDiblokir

// 2. keputusan akhir transaksi
let bisaTransfer = saldoCukup && statusAkunAman

// 3. pembaruan saldo menggunakan compound assignment
saldoRekening -= nominalTransfer

print("Bisa Transfer: \(bisaTransfer)")
print("Sisa Saldo: \(saldoRekening)")

// hands-on practice

let totalDetik = 135
let menit = totalDetik / 60 // 2 menit
let sisaDetik = totalDetik % 60 // 15 detik

print("Durasi video: \(menit) menit \(sisaDetik) detik")

let bateraiPersen = 15
let sedangdiCas = false
let tampilkanPeringatanBaterai = (bateraiPersen <= 20) && !sedangdiCas

print("Munculkan pop-up baterai lemah: \(tampilkanPeringatanBaterai)")

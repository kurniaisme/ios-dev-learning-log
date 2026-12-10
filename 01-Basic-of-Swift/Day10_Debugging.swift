//
//  Day10_Debugging.swift
//  
//
//  Created by Kurnia Ismi Sholihati on 10/12/26.
//
import Foundation

func hitungRataRataLulus(daftarNilai: [Int]) -> Double {
    var total = 0
    var jumlahLulus = 0
    
    for nilai in daftarNilai {
        if nilai > 70 {                // Bug 1: menggunakan '>', jika nilai pas 70 tidak dianggap lulus
            total += nilai
            jumlahLulus += 1
        }
    }
    // Bug 2: Jika tidak ada yang lulus (jumlahLulus == 0), maka akan terjadi pembagian (0/0)
    return Double(total / jumlahLulus)  // Bug 3: pembagian Int dilakukan sebelum dikonversi ke double
}

let daftarNilaiSiswa: [Int] = [80, 100, 30, 70, 90]
let rataRataLulus = hitungRataRataLulus(daftarNilai: daftarNilaiSiswa)
print(rataRataLulus)

// hands-on practice

let transaksi = [50000, -10000, 120000, 0, 75000]
var saldo = 0

for (index, nominal) in transaksi.enumerated() {
    if nominal <= 0 {
        print("[DEBUG] Index \(index): Nominal tidak valid (\(nominal)), dilewati.")
        continue
    }
    saldo += nominal
    print("[DEBUG] Index \(index): +\(nominal) -> Saldo sementara: \(saldo)")
}

print("Saldo akhir valid: \(saldo)")

// notes:
// continue : melewati sisa kode pada iterasi perulangan saat ini dan langsung melanjutkan ke iterasi berikutnya. Perulangan tidak berhenti total, hanya melompati satu putaran yang memenuhi kondisi tertentu.

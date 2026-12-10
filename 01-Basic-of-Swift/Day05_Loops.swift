//
//  Day5_Loops.swift
//  
//
//  Created by Kurnia Ismi Sholihati on 07/12/26.
//

import Foundation

// 1. for -in
for nomorUrut in 1...5 {
    print("Mengunduh file ke-\(nomorUrut)")
}

// code walkthrough
var percobaanKoneksi = 1
var berhasilTerhubung = false

while percobaanKoneksi <= 3 && !berhasilTerhubung {
    print("mencoba menghubungkan ke server (percobaan ke-\(percobaanKoneksi)...")
    if percobaanKoneksi == 2 {
        berhasilTerhubung = true
        print("Koneksi berhasil")
    }
    percobaanKoneksi += 1
}

for nomorAntrean in 1...6 {
    if nomorAntrean % 2 != 0 {
        continue
    }
    print("loket VIP melayani antrean no: \(nomorAntrean)")
}

var energiKarakter = 0

while energiKarakter > 0 { // false
    print("While : Karakter menyerang!")
    energiKarakter -= 10
}
repeat { // true - karena tidak ada syarat
    print("Repeat-While : Karakter melakukan serangan terakhir!")
    energiKarakter -= 10 // energi karakter = -10
} while energiKarakter > 0 // langsung berhenti karena false (-10 < 0)

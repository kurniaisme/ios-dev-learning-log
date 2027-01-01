//
//  CaseStudy20.swift
//  
//
//  Created by Kurnia Ismi Sholihati on 01/01/27.
//
import Foundation

struct KunciPintuPintar {
    let namaPintu: String
    private var kodePIN: String
    private(set) var isTerkunci: Bool = true
    private(set) var jumlahGagal: Int = 0
    
    init(namaPintu: String, kodePIN: String) {
        self.namaPintu = namaPintu
        self.kodePIN = kodePIN
    }
    
    mutating func bukaPintu(denganPIN input: String) -> Bool {
        if jumlahGagal >= 3 {
            print("Pintu diblokir sementara karena terlalu banyak percobaan gagal.")
            isTerkunci = true
            return false
        } else if input == kodePIN {
            isTerkunci = false
            jumlahGagal = 0
            print("Akses diterima. \(namaPintu) terbuka.")
            return true
        } else {
            jumlahGagal += 1
            isTerkunci = true
            print("PIN salah! percobaan gagal ke-\(jumlahGagal)")
            return false
        }
    }
    
    mutating func kunciPintu() {
        isTerkunci = true
        print("\(namaPintu) berhasil dikunci.")
    }
}

var kunciKamar = KunciPintuPintar(namaPintu: "Kamar Kurnia", kodePIN: "05041983")
print("Status Awal  : \(kunciKamar.isTerkunci)")
let pinSalah = kunciKamar.bukaPintu(denganPIN: "12345678")
print("Status Kedua : \(pinSalah)")
kunciKamar.kunciPintu()
print("Kunci Kamar  : \(kunciKamar.isTerkunci)")

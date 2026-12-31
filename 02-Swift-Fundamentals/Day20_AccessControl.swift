//
//  Day20_AccessControl.swift
//  
//
//  Created by Kurnia Ismi Sholihati on 31/12/26.
//
import Foundation

struct RekeningBank {
    let nomorRekening: String
    // boleh dibaca dari luar, tapi hanya boleh diubah lewat method di dalam struct ini
    private(set) var saldo: Int = 0
    // disembunyikan sepenunya dari luar
    private var pinRahasia: String
    
    init(nomorRekening: String, pinAwal: String) {
        self.nomorRekening = nomorRekening
        self.pinRahasia = pinAwal
    }
    
    mutating func setor(nominal: Int) {
        guard nominal > 0 else {
            return
        }
        saldo += nominal
        catatLogInternal("Setor Rp \(nominal)")
    }
    
    func verifikasiPIN(_ input: String) -> Bool {
        return input == pinRahasia
    }
    
    private func catatLogInternal(_ pesan: String) {
        print("[AUDIT LOG - \(nomorRekening)] \(pesan)")
    }
}

var rekening = RekeningBank(nomorRekening: "12345678", pinAwal: "9988")
rekening.setor(nominal: 1000000)
print("Saldo saat ini: \(rekening.saldo)")
rekening.setor(nominal: 50000000)
print("Saldo saat ini: \(rekening.saldo)")

// Hands-on Practice
class SkorGame {
    private(set) var poin: Int = 0
    private let batasMaksimal: Int = 100
    
    func tambahPoin(_ tambahan: Int) {
        guard tambahan > 0 else { return }
        poin = min(poin + tambahan, batasMaksimal)
    }
}

let skor = SkorGame()
skor.tambahPoin(45)
skor.tambahPoin(80)
print("Skor Akhir: \(skor.poin)")

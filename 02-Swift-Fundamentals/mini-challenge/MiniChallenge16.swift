//
//  MiniChallenge16.swift
//  
//
//  Created by Kurnia Ismi Sholihati on 21/12/26.
//
import Foundation

/*
 soal:
 Perbaiki kode class di bawah ini yang memiliki 2 kesalahan terkait aturan init dan mutating:
 
 class PemutarMusik {
     let judulLagu: String
     var sedangMemutar: Bool
     
     mutating func tekanPlayPause() {
         sedangMemutar = !sedangMemutar
     }
 }

 let lagu1 = PemutarMusik(judulLagu: "Lofi Study", sedangMemutar: false)
 lagu1.tekanPlayPause()
 print("Memutar: \(lagu1.sedangMemutar)")
 
 */

class PemutarMusik {
    let judulLagu: String
    var sedangMemutar: Bool
    
    init(judulLagu: String, sedangMemutar: Bool) {
        self.judulLagu = judulLagu
        self.sedangMemutar = sedangMemutar
    }
    
    func tekanPlayPause() {
        sedangMemutar = !sedangMemutar
    }
}

let lagu1 = PemutarMusik(judulLagu: "Lofi Study", sedangMemutar: false)
lagu1.tekanPlayPause()
print("Memutar: \(lagu1.sedangMemutar)")

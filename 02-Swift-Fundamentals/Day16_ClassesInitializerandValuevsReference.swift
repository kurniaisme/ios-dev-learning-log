//
//  Day16_ClassesInitializerandValuevsReference.swift
//  
//
//  Created by Kurnia Ismi Sholihati on 21/12/26.
//
import Foundation

// code walkthrough

// 1. Struct (Value Type - Salinan Terpisah)
struct CatatanStruct {
    var teks: String
}

var s1 = CatatanStruct(teks: "Awal")
var s2 = s1
s2.teks = "Diubah"
print("Struct -> s1: \(s1.teks), s2: \(s2.teks)")

// 2. Class (Reference Type - Berbagi Alamat Memori yang Sama)
class CatatanClass {
    var teks: String
    
    // wajib menulis init di dalam class
    init(teks: String) {
        self.teks = teks    // 'self.teks' = properti class, 'teks' = parameter init
    }
    
    // tidak butuh kata kunci mutating
    func perbarui(teksBaru: String) {
        teks = teksBaru
    }
}

let c1 = CatatanClass(teks: "Awal")
let c2 = c1             // membagikan referensi ke objek yang sama
c2.perbarui(teksBaru: "Diubah")
print("Class  -> c1: \(c1.teks), c2: \(c2.teks)")   // keduanya menjadi diubah


// Hands-on Practice

class ProfilPengguna {
    var nama: String
    var pengikut: Int
    
    init(nama: String, pengikut: Int = 0) {
        self.nama = nama
        self.pengikut = pengikut
    }
}

let profilA = ProfilPengguna(nama: "Kurnia", pengikut: 120)
let profilB = profilA
let profilC = ProfilPengguna(nama: "Kurnia", pengikut: 120)

// Operator === mengecek apakah menunjuk alamat memori yang SAMA (khusus class)
print("A dan B objek yang sama? \(profilA === profilB)") // true
print("A dan C objek yang sama? \(profilA === profilC)") // false (walau isiny sama!)

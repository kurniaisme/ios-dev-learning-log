//
//  CaseStudy4.swift
//  
//
//  Created by Kurnia Ismi Sholihati on 06/12/26.
//

import Foundation

let beratPaket: Double = 1.0
let tierMember: String = "Silver"
var biayaDasar: Int = 0

if beratPaket <= 1 {
    biayaDasar = 10000
} else if (beratPaket > 1) && (beratPaket <= 5) {
    biayaDasar = 25000
} else {
    biayaDasar = 50000
}

switch tierMember {
case "Gold":
    biayaDasar = 0
case "Silver":
    biayaDasar = max(0, biayaDasar - 5000)
case "Regular":
    break
default:
    print("tier tidak valid")
}

print("---- Rincian Paket ----")
print("Tier Member  : \(tierMember)")
print("Total Ongkir : \(biayaDasar)")

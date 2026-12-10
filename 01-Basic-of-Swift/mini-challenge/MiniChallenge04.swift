//
//  MiniChallenge4.swift
//  
//
//  Created by Kurnia Ismi Sholihati on 06/12/26.
//

import Foundation

let durasiJam = 5

if durasiJam < 1 {
    print("Tarif Parkir: Gratis")
} else if (durasiJam >= 1) && (durasiJam <= 3) {
    print("Tarif Parkir: Rp 5.000")
} else {
    print("Tarif Parkir: Rp 15.000")
}

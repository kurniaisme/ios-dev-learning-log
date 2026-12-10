//
//  CaseStudy3.swift
//  
//
//  Created by Kurnia Ismi Sholihati on 06/12/26.
//

import Foundation

let totalBelanja = 100000
let isMemberVIP = false
//let isPesananPertama = true
let isPesananPertama = false
let isAkunSuspended = false

let berhakGratisOngkir: Bool = (totalBelanja >= 100000) && (isMemberVIP || isPesananPertama) && !isAkunSuspended
print("Klaim Gratis Ongkir: \(berhakGratisOngkir)")

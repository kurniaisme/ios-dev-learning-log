//
//  MiniChallenge3.swift
//  
//
//  Created by Kurnia Ismi Sholihati on 06/12/26.
//

import Foundation

let passwordInput = "rahasia123"
let passwordTersimpan = "rahasia123"
var percobaanGagal = 2

let loginBerhasil = (passwordInput == passwordTersimpan) || (percobaanGagal < 3)
print("Status login: \(loginBerhasil)")

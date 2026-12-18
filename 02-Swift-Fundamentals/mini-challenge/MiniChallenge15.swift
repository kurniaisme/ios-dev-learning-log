//
//  MiniChallenge15.swift
//  
//
//  Created by Kurnia Ismi Sholihati on 19/12/26.
//
import Foundation
/*
 -- Perbaiki kode struct di bawah ini yang memiliki 2 kesalahan terkait aturan mutating dan deklarasi instance:
 
 struct DompetDigital {
     let namaPemilik: String
     var saldo: Int
     
     func tarikSaldo(nominal: Int) {
         guard nominal <= saldo else {
             print("Saldo tidak cukup!")
             return
         }
         saldo -= nominal
     }
 }

 let dompetKu = DompetDigital(namaPemilik: "Kurnia", saldo: 100000)
 dompetKu.tarikSaldo(nominal: 25000)
 print("Sisa saldo: \(dompetKu.saldo)")
 */

struct DompetDigital {
    let namaPemilik: String
    var saldo: Int
    // mutating func: menimpa seluruh struct tersebut dengan salinan nilai baru.
    mutating func tarikSaldo(nominal: Int) {
        guard nominal <= saldo else {
            print("Saldo tidak cukup!")
            return
        }
        saldo -= nominal
    }
}

var dompetKu = DompetDigital(namaPemilik: "Kurnia", saldo: 100000)
dompetKu.tarikSaldo(nominal: 25000)
print("Sisa saldo: \(dompetKu.saldo)")

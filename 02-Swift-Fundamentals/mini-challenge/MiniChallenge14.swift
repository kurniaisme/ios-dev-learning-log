//
//  MiniChallenge14.swift
//  
//
//  Created by Kurnia Ismi Sholihati on 18/12/26.
//
import Foundation
/*
 soal:
 
 -- Ubah tipe parameter `prioritas` agar memakai enum `PrioritasTugas`, bukan String!
 
 func tampilkanLabelPrioritas(prioritas: String) {
     switch prioritas {
     case "rendah":
         print("🟢 Santai, kerjakan nanti")
     case "sedang":
         print("🟡 Kerjakan hari ini")
     case "tinggi":
         print("🔴 Segera selesaikan sekarang!")
     default:
         print("Prioritas tidak dikenal")
     }
 }

 tampilkanLabelPrioritas(prioritas: "tinggi")
 
 */
enum PrioritasTugas: String {
    case rendah = "[R] Santai, kerjakan nanti"
    case sedang = "[S] Kerjakan hari ini"
    case tinggi = "[T] Segera selesaikan sekarang!"
}

func tampilkanLabelPrioritas(prioritas: PrioritasTugas) {
   
    switch prioritas {
    case .rendah:
        print(prioritas.rawValue)
    case .sedang:
        print(prioritas.rawValue)
    case .tinggi:
        print(prioritas.rawValue)
    }
}


tampilkanLabelPrioritas(prioritas: .tinggi)

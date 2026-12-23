//
//  MiniChallenge18.swift
//  
//
//  Created by Kurnia Ismi Sholihati on 24/12/26.
//
import Foundation

/*
 soal:
 1. Perbaiki fungsi Generic di bawah ini agar bisa menggunakan operator == untuk mencari apakah sebuah elemen ada di dalam Array:
 2. Tambahkan Type Constraint yang tepat pada <T> agar baris `elemen == target` tidak error!
 func cekKeberadaan<T>(daftar: [T], target: T) -> Bool {
     for elemen in daftar {
         if elemen == target {
             return true
         }
     }
     return false
 }

 print(cekKeberadaan(daftar: ["Swift", "Xcode", "Git"], target: "Xcode"))
 */

func cekKeberadaan<T:Equatable>(daftar: [T], target: T) -> Bool {
    for elemen in daftar {
        if elemen == target {
            return true
        }
    }
    return false
}

print(cekKeberadaan(daftar: ["Swift", "Xcode", "Git"], target: "Xcode"))



/*
 
 Perbedaan Equatable vs Comparable

 1. Equatable: Digunakan khusus untuk mengecek kesamaan (== dan !=). Contohnya seperti tipe data Bool, UUID, atau struct buatan sendiri yang tidak punya urutan besar/kecil.
 2. Comparable: Digunakan untuk mengecek urutan/perbandingan (<, >, <=, >=). Semua tipe data yang Comparable pasti Equatable, tetapi tidak semua yang Equatable itu Comparable.
 
 */

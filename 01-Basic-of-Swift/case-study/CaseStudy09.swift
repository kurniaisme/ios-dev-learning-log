//
//  CaseStudy9.swift
//  
//
//  Created by Kurnia Ismi Sholihati on 09/12/26.
//
import Foundation

var mataKuliahPrasyarat: Set<String> = ["Algoritma", "Struktur Data", "Basis Data", "Pemrograman Dasar"]
let mataKuliahLulus: Set<String> = ["Algoritma", "Pemrograman Dasar", "Matematika Diskrit"]

func evaluasiPrasyarat(prasyarat: Set<String>, sudahLulus: Set<String>) -> (siapAmbil: Bool, sisaMatkul: Set<String>) {
    sisaMatkul = prasyarat.subtracting(sudahLulus)
    siapAmbil = sisaMatkul.isEmpty
    return (siapAmbil, sisaMatkul)
}

var (siapAmbil, sisaMatkul) = evaluasiPrasyarat(prasyarat: mataKuliahPrasyarat, sudahLulus: mataKuliahLulus)
print("Mata Kuliah siap ambil: \(siapAmbil)")
print("Mata Kuliah belum diambil: \(sisaMatkul)")

//
//  CaseStudy6.swift
//  
//
//  Created by Kurnia Ismi Sholihati on 08/12/26.
//
import Foundation

func hitungBMI(beratKg: Double, tinggiMeter: Double) -> Double {
    let bmi = beratKg / (tinggiMeter * tinggiMeter)
    return bmi
}

func tentukanKategoriBMI(nilaiBMI: Double) -> String {
    if nilaiBMI < 18.5 {
        return("Berat badan kurang")
    } else if nilaiBMI < 25.0 {
        return("Berat badan normal")
    } else if nilaiBMI < 30.0 {
        return("Berat badan berlebih")
    } else {
        return("Obesitas")
    }
}

let nilai1 = hitungBMI(beratKg: 30.0, tinggiMeter: 1.25)
let kategori1 = tentukanKategoriBMI(nilaiBMI: nilai1)

print("Nilai BMI: \(String(format: "%.2f", nilai1))") // Nilai BMI: 19.20
print("Kategori: \(kategori1)")

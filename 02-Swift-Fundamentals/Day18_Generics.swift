//
//  Day18_Generics.swift
//  
//
//  Created by Kurnia Ismi Sholihati on 24/12/26.
//
import Foundation

func cetakData<T>(nilai: T) {
    print("Isi data: \(nilai)")
}

cetakData(nilai: 42)
cetakData(nilai: "Kurnia")

func apakahSama<T: Equatable>(nilai1: T, nilai2: T) -> Bool {
    return nilai1 == nilai2
}

print(apakahSama(nilai1: 34, nilai2: 34))
print(apakahSama(nilai1: 31, nilai2: 34))

// Code Walkthrough

struct KotakSimpan<T> {
    private var daftarItem: [T] = []
    
    mutating func tambah(_ item: T) {
        daftarItem.append(item)
    }
    
    func ambilTerakhir() -> T? {
        return daftarItem.last
    }
    
    var jumlah: Int {
        daftarItem.count
    }
}


var kotakAngka = KotakSimpan<Int>()
kotakAngka.tambah(10)
kotakAngka.tambah(20)
print("Angka terakhir: \(kotakAngka.ambilTerakhir() ?? 0)")

var kotakCatatan = KotakSimpan<String>()
kotakCatatan.tambah("Belajar Generics")
kotakCatatan.tambah("Push ke GitHub")
print("Catatan terakhir: \(kotakCatatan.ambilTerakhir() ?? "-")")

// Hands-on Practice

func cariNilaiTerbesar<T: Comparable>(a: T, b: T) -> T {
    return a > b ? a : b
}

print(cariNilaiTerbesar(a: 15, b: 42))
print(cariNilaiTerbesar(a: 3.14, b: 2.71))
print(cariNilaiTerbesar(a: "Apel", b: "Jeruk"))

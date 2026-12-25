//
//  Day19_ErrorHandling.swift
//  
//
//  Created by Kurnia Ismi Sholihati on 25/12/26.
//
import Foundation

enum ErrorTransfer: Error {
    case saldoKurang(kurangnya: Int)
    case nominalTidakValid
}

func transfer(saldo: Int, nominal: Int) throws -> Int {
    guard nominal > 0 else {
        throw ErrorTransfer.nominalTidakValid
    }
    guard saldo >= nominal else {
        throw ErrorTransfer.saldoKurang(kurangnya: nominal - saldo)
    }
    return saldo - nominal
}

do {
    let sisaSaldo = try transfer(saldo: 50000, nominal: 75000)
    print("Transfer berhasil! Sisa saldo: Rp \(sisaSaldo)")
} catch ErrorTransfer.nominalTidakValid {
    print("Gagal: nominal transfer harus lebih dari Rp. 0")
} catch ErrorTransfer.saldoKurang(let kurangnya) {
    print("Gagal: Saldo anda kurang Rp. \(kurangnya)")
} catch {
    print("Terjadi kesalahan tak terduga: \(error)")
}

let hasilOpsional = try? transfer(saldo: 50000, nominal: -1000)
print("Hasil dengan try?: \(String(describing: hasilOpsional))")

// Hands-on Practice

enum PasswordError: Error {
    case terlaluPendek
    case terlaluSederhana
    case kosong
}

func validasiPassword(_ password: String) throws -> String {
    guard !password.isEmpty else {
        throw PasswordError.kosong
    }
    guard password.count >= 6 else {
        throw PasswordError.terlaluPendek
    }
    guard password != "12345" && password != "password" else {
        throw PasswordError.terlaluSederhana
    }
    return "Password Kuat dan Aman"
}

let inputPassword = ""

do {
    let status = try validasiPassword(inputPassword)
    print(status)
} catch PasswordError.terlaluPendek {
    print("Error: Password minimal harus 6 karakter.")
} catch PasswordError.terlaluSederhana {
    print("Error: Password terlalu mudah ditebak.")
} catch {
    print("Eror lain: \(error)")
}

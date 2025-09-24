//
//  Country.swift
//  Forelesning9
//
//  Created by Nadeem Ahmed on 23/09/2025.
//

import Foundation

struct Country: Decodable, Identifiable {
    let id = UUID()  // Bruk UUID fordi API ikke gir unik ID
    let name: CountryName
    let region: String?
    let subregion: String?
    let population: Int?
    let flags: Flag?
    let coatOfArms: CoatOfArms?
    
    struct CountryName: Decodable {
        let common: String
        let official: String
    }
    
    struct Flag: Decodable {
        let png: String?
        let svg: String?
        let alt: String?
    }
    
    struct CoatOfArms: Decodable {
        let png: String?
        let svg: String?
    }
}

//
//  Movie.swift
//  MoviesAppUIKit
//
//  Created by Manyuchi, Carrington C on 2026/03/03.
//

import Foundation

struct MovieResponse: Codable {
    let Search: [Movie]
}

struct Movie: Codable {
    let title: String
    let year: String
    
    private enum CodingKeys: String, CodingKey {
        case title = "Title"
        case year = "Year"
    }
    
}

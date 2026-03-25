//
//  Movie.swift
//  moviesBook
//
//  Created by Talha on 23.03.2026.
//

import Foundation

struct Movie: Codable, Sendable {
    
    let title : String?
    let year : String?
    let imdbID : String?
    let type : String?
    let poster : String?
    
    private enum CodingKeys: String, CodingKey {
        
        case title = "Title"
        case year = "Year"
        case imdbID = "imdbID"
        case type = "Type"
        case poster = "Poster"

    }
}

struct Comingmovies : Codable, Sendable {
    let movies : [Movie]
    
    enum CodingKeys: String, CodingKey {
        case movies = "Search"
    }
}

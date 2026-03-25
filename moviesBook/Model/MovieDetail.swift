//
//  MovieDetail.swift
//  moviesBook
//
//  Created by Talha on 24.03.2026.
//

import Foundation


struct MovieDetail : Codable {
    let title : String
    let year : String
    let runtime : String
    let genre : String
    let director : String
    let actors : String
    let writer :String
    let plot : String
    let country : String
    let awards : String
    let poster : String
    let metascore : String
    let imdbRating : String
    let imdbID : String
    let production : String
    

    private enum CodingKeys : String, CodingKey {
        case title = "Title"
        case year = "Year"
        case runtime = "Runtime"
        case genre = "Genre"
        case director = "Director"
        case actors = "Actors"
        case writer = "Writer"
        case plot = "Plot"
        case country = "Country"
        case awards = "Awards"
        case poster = "Poster"
        case metascore = "Metascore"
        case imdbRating = "imdbRating"
        case imdbID = "imdbID"
        case production = "Production"
    }
    
}



//
//  DownloaderClient.swift
//  moviesBook
//
//  Created by Talha on 23.03.2026.
//

import Foundation

class DownloaderClient {
    
    func downloadMovies(search : String, completion : @escaping (Result<[Movie]?, DownloaderError>) -> Void){
        
        guard let url = URL(string: "https://www.omdbapi.com/?s=\(search)&apikey=2ad9e903") else {
            return completion(.failure(.wrongUrl))
        }
        
        URLSession.shared.dataTask(with: url) { data, response, error in

            guard let data = data, error == nil else {
                return completion(.failure(.noData))
            }
            
            
            guard let movieResponse = try? JSONDecoder().decode(Comingmovies.self, from: data) else {
                return completion(.failure(.decodingError))
            }
            
            completion(.success(movieResponse.movies))
        }.resume()
        
        
    }
    
    func movieDetailDownload(imdbID : String, comletion: @escaping(Result<MovieDetail, DownloaderError>)-> Void) {
        
        guard let url = URL(string: "https://www.omdbapi.com/?i=\(imdbID)&apikey=2ad9e903") else {
            return comletion(.failure(.noData))
        }
        
        URLSession.shared.dataTask(with: url) { data, response, error in
            guard let data = data, error == nil else {
                return comletion(.failure(.noData))
            }
            
            guard let movieDetail = try? JSONDecoder().decode(MovieDetail.self, from: data) else {
                return comletion(.failure(.decodingError))
            }
            
            comletion(.success(movieDetail))
        }.resume()
        
    }
    
}

enum DownloaderError : Error {
    case wrongUrl
    case noData
    case decodingError
}

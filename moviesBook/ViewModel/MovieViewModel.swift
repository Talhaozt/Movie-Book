//
//  MovieViewModel.swift
//  moviesBook
//
//  Created by Talha on 23.03.2026.
//

import Foundation
import SwiftUI
internal import Combine

class MovieListViewModel : ObservableObject{
    
    @Published var movies = [MovieViewModel]()
    let downloaderClient = DownloaderClient()
    
    func searchMoview(search : String){
        downloaderClient.downloadMovies(search: search) { (conclusion) in
            switch conclusion {
            case .failure(let error):
                print(error.localizedDescription)
            case .success(let movieArray):
                if let movieArray = movieArray {
                    DispatchQueue.main.async{
                        self.movies = movieArray.map(MovieViewModel.init)
                    }
                }
            }
        }
    }
}

struct MovieViewModel {
    let movie : Movie
    
    var title : String {
        movie.title ?? ""
    }
    
    var poster : String {
        movie.poster ?? ""
    }
    
    var year : String {
        movie.year ?? ""
    }
    
    var imdbID : String {
        movie.imdbID ?? ""
    }
}

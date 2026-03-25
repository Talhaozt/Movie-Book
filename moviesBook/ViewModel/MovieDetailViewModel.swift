//
//  MovieDetailViewModel.swift
//  moviesBook
//
//  Created by Talha on 24.03.2026.
//

import Foundation
import SwiftUI
internal import Combine


class MovieDetailViewModel :ObservableObject {

    @Published var movieDetail : MovieDetailsViewModel?
    
    let downloaderClient = DownloaderClient()
    
    func getMovieDetail(imdbID : String) {
        downloaderClient.movieDetailDownload(imdbID: imdbID) { (conclusion) in
            switch conclusion {
            case .failure(let error):
                print(error)
            case .success(let movieDetail):
                DispatchQueue.main.async {
                    self.movieDetail = MovieDetailsViewModel(detail: movieDetail)
                }
            }
        }
    }
}
 
struct MovieDetailsViewModel {
    let detail : MovieDetail
    
    var title : String {
        detail.title
    }
    
    var poster : String {
        detail.poster
    }
    
    var year : String {
        detail.year
    }
    
    var imdbID : String {
        detail.imdbID
    }
    
    var runtime : String {
        detail.runtime
    }
    
    var genre : String {
        detail.genre
    }
    
    var director : String {
        detail.director
    }
    
    var actors : String {
        detail.actors
    }
    
    var writer : String {
        detail.writer
    }
    
    var plot : String {
        detail.plot
    }
    
    var country : String {
        detail.country
    }
    
    var awards : String {
        detail.awards
    }
    
    var metascore : String {
        detail.metascore
    }
    
    var imdbRating : String {
        detail.imdbRating
    }
    
    var production : String {
        detail.production
    }
    
}

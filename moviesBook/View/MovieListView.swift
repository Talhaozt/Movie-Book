//
//  ContentView.swift
//  moviesBook
//
//  Created by Talha on 23.03.2026.
//

import SwiftUI

struct MovieListView: View {
    @ObservedObject var movieListViewModel : MovieListViewModel
    
    @State var movieToSearch = ""
    
    init() {
        self.movieListViewModel = MovieListViewModel()
        
    }
    
    var body: some View {
        NavigationView{
            VStack {
                TextField("search for movies", text: $movieToSearch) {
                    self.movieListViewModel.searchMoview(search: movieToSearch.trimmingCharacters(in: .whitespacesAndNewlines).addingPercentEncoding(withAllowedCharacters: .urlHostAllowed) ?? movieToSearch)
                }
                .padding()
                .background(Color.white)
                .cornerRadius(14)
                .overlay(
                    RoundedRectangle(cornerRadius: 12)
                        .stroke(Color.black.opacity(0.5), lineWidth: 1)
                )
                .padding(.horizontal)
                List(movieListViewModel.movies, id: \.imdbID) { movie in
                    NavigationLink {
                        DetailView(imdbID: movie.imdbID)
                    } label: {
                        HStack {
                            Images(url: movie.poster)
                                .frame(width: 90, height: 120)
                                .cornerRadius(12)
                            
                            VStack(alignment: .leading){
                                Text(movie.title)
                                    .font(.title3)
                                Text(movie.year)
                                    .foregroundColor(.orange)
                            }
                            
                        }
                    }

                    
                }.navigationTitle(Text("Movies"))
                    
            }
        }.onAppear{
            if movieListViewModel.movies.isEmpty{
                movieListViewModel.searchMoview(search: "Harry Potter")
            }
        }
    }
}

#Preview {
    MovieListView()
}

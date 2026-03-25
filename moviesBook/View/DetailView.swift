//
//  DetailView.swift
//  moviesBook
//
//  Created by Talha on 24.03.2026.
//

import SwiftUI

struct DetailView: View {
    let imdbID : String
    @ObservedObject var movieDetailViewModel = MovieDetailViewModel()
    var body: some View {
        
        VStack{
            ScrollView{
                    Images(url: movieDetailViewModel.movieDetail?.poster ?? "https://m.media-amazon.com/images/M/MV5BYzYyN2FiZmUtYWYzMy00MzViLWJkZTMtOGY1ZjgzNWMwN2YxXkEyXkFqcGc@._V1_SX300.jpg")
                        .frame(width: 350,height: 250)
                        .clipped()
                        .overlay(
                            LinearGradient(gradient: Gradient(colors: [.black.opacity(0.0),.black.opacity(0.75)]), startPoint: .top,
                                endPoint: .bottom
                                          )
                            
                        )
                        
                        .cornerRadius(12)
                        .shadow(color: .black.opacity(0.18), radius: 12, x: 0, y: 8)
                    
                    Text(movieDetailViewModel.movieDetail?.title ?? "Movie Name")
                        .font(.system(size: 32, weight: .bold))
                        .padding(.top)
                        .padding(.horizontal)
                        .multilineTextAlignment(.center)
                    
                VStack(alignment: .leading, spacing: 10) {
                    Text("Plot")
                        .font(.headline)
                        .fontWeight(.bold)
                    
                    Text(movieDetailViewModel.movieDetail?.plot ?? "No plot available.")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                        .fixedSize(horizontal: false, vertical: true)
                }
                .padding()
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(
                    RoundedRectangle(cornerRadius: 18)
                        .fill(Color.white)
                        .shadow(color: .black.opacity(0.08), radius: 6, x: 0, y: 3)
                )
                .padding(.horizontal)
                HStack{
                    Image(systemName: "video.fill")
                        .padding(.horizontal)
                    
                    VStack(alignment: .leading, spacing: 10) {
                            
                            Text("Director")
                                .font(.headline)
         
                        Text(movieDetailViewModel.movieDetail?.director ?? "")
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                            .fixedSize(horizontal: false, vertical: true)
                    }
                    .padding()
                    .frame(maxWidth: .infinity, alignment: .leading)
                }
                .background(
                    RoundedRectangle(cornerRadius: 18)
                        .fill(Color.white)
                        .shadow(color: .black.opacity(0.08), radius: 6,x: 0, y: 3)
                ).padding(.horizontal)
                
                HStack(alignment: .top, spacing: 40) {
                    Image(systemName: "person.3.fill")
                        .font(.title3)
                        .foregroundColor(.black)
                        .frame(width: 24)

                    VStack(alignment: .leading, spacing: 6) {
                        Text("Actors")
                            .font(.headline)

                        Text(movieDetailViewModel.movieDetail?.actors ?? "")
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                            .fixedSize(horizontal: false, vertical: true)
                    }

                    Spacer()
                }
                .padding()
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(
                    RoundedRectangle(cornerRadius: 18)
                        .fill(Color.white)
                        .shadow(color: .black.opacity(0.08), radius: 6, x: 0, y: 3)
                )
                .padding(.horizontal)
                
                HStack{
                    Image(systemName: "gauge.with.needle.fill")
                        .padding(.horizontal)
                    
                    VStack(alignment: .leading, spacing: 10) {
                            
                            Text("Run Time")
                                .font(.headline)
         
                        Text(movieDetailViewModel.movieDetail?.runtime ?? "")
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                            .fixedSize(horizontal: false, vertical: true)
                    }
                    .padding()
                    .frame(maxWidth: .infinity, alignment: .leading)
                }
                .background(
                    RoundedRectangle(cornerRadius: 18)
                        .fill(Color.white)
                        .shadow(color: .black.opacity(0.08), radius: 6,x: 0, y: 3)
                ).padding(.horizontal)
                
                HStack{
                    Image(systemName: "medal.fill")
                        .padding(.horizontal)
                    
                    VStack(alignment: .leading, spacing: 10) {
                            
                            Text("Awards")
                                .font(.headline)
         
                        Text(movieDetailViewModel.movieDetail?.awards ?? "")
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                            .fixedSize(horizontal: false, vertical: true)
                    }
                    .padding()
                    .frame(maxWidth: .infinity, alignment: .leading)
                }
                .background(
                    RoundedRectangle(cornerRadius: 18)
                        .fill(Color.white)
                        .shadow(color: .black.opacity(0.08), radius: 6,x: 0, y: 3)
                ).padding(.horizontal)
                
                HStack{
                    Image(systemName: "align.horizontal.left.fill")
                        .padding(.horizontal)
                    
                    VStack(alignment: .leading, spacing: 10) {
                            
                            Text("Meta Score")
                                .font(.headline)
         
                        Text(movieDetailViewModel.movieDetail?.metascore ?? "")
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                            .fixedSize(horizontal: false, vertical: true)
                    }
                    .padding()
                    .frame(maxWidth: .infinity, alignment: .leading)
                }
                .background(
                    RoundedRectangle(cornerRadius: 18)
                        .fill(Color.white)
                        .shadow(color: .black.opacity(0.08), radius: 6,x: 0, y: 3)
                ).padding(.horizontal)
                HStack{
                    Image(systemName: "star.fill")
                        .padding(.horizontal)
                    
                    VStack(alignment: .leading, spacing: 10) {
                            
                            Text("IMDB RATING")
                                .font(.headline)
         
                        Text(movieDetailViewModel.movieDetail?.imdbRating ?? "")
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                            .fixedSize(horizontal: false, vertical: true)
                    }
                    .padding()
                    .frame(maxWidth: .infinity, alignment: .leading)
                }
                .background(
                    RoundedRectangle(cornerRadius: 18)
                        .fill(Color.white)
                        .shadow(color: .black.opacity(0.08), radius: 6,x: 0, y: 3)
                ).padding(.horizontal)
                
                
                    
                    Spacer()
                
                }.onAppear {
                    self.movieDetailViewModel.getMovieDetail(imdbID: imdbID)
                    
                }
        }.navigationTitle("Movie Details")

    }
}

#Preview {
    DetailView(imdbID: "tt3896198")
}

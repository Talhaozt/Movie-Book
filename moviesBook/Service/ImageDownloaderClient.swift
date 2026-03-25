//
//  ImageDownloaderClient.swift
//  moviesBook
//
//  Created by Talha on 24.03.2026.
//

import Foundation
internal import Combine

class ImageDownloaderClient : ObservableObject{
    @Published var downloadedImage : Data?
    func downloadImage(url : String){
        
        guard let imageUrl = URL(string: url) else{
            return
        }
        
        URLSession.shared.dataTask(with: imageUrl) { data, response, error in
            guard let data = data, error == nil else {
                return
            }
            DispatchQueue.main.async {
                self.downloadedImage = data
            }
            
        }.resume()
    }
    
}

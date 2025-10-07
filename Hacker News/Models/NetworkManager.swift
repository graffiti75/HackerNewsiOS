//
//  NetworkManager.swift
//  Hacker News
//
//  Created by graffiti75 on 06/10/25.
//

import Foundation
import Combine

class NetworkManager: ObservableObject {
    
    @Published var posts = [Post]()
    @Published var isLoading = false
    @Published var errorMessage: String?
    
    private let urlString = "https://hn.algolia.com/api/v1/search?tags=front_page"
        
    func fetchData() async {
        guard let url = URL(string: urlString) else {
            errorMessage = "Invalid URL"
            return
        }
        
        isLoading = true
        errorMessage = nil
        
        do {
            let (data, _) = try await URLSession.shared.data(from: url)
            let results = try JSONDecoder().decode(Results.self, from: data)
            posts = results.hits
        } catch {
            errorMessage = "Failed to load posts: \(error.localizedDescription)"
            print("Error fetching data: \(error)")
        }
        
        isLoading = false
    }
    
    /*
    func fetchData() {
        if let url = URL(string: "https://hn.algolia.com/api/v1/search?tags=front_page") {
            let session = URLSession(configuration: .default)
            let task = session.dataTask(with: url) { (data, response, error) in
                if error == nil {
                    let decoder = JSONDecoder()
                    if let safeData = data {
                        do {
                            let results = try decoder.decode(Results.self, from: safeData)
                            DispatchQueue.main.async {
                                self.posts = results.hits
                            }
                        } catch {
                            print(error)
                        }
                    }
                }
            }
            task.resume()
        }
    }
     */
}

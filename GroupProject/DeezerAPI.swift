//
//  DeezerAPI.swift
//  GroupProject
//
//  Created by Omila De Silva on 2025-11-05.
//

import Foundation


struct DeezerAPI {
    static let baseURL = "https://api.deezer.com/search?q="
    
    func searchTracks(query: String) async throws -> [Track] {
        
        // 1. Construct the URL and handle encoding
        guard let urlString = (DeezerAPI.baseURL + query).addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed),
              let url = URL(string: urlString) else {
            throw NetworkError.invalidURL
        }
        
        // 2. Fetch data
        let (data, response) = try await URLSession.shared.data(from: url)
        
        // 3. Validate HTTP response status code
        guard let httpResponse = response as? HTTPURLResponse,
              (200...299).contains(httpResponse.statusCode) else {
            throw NetworkError.invalidResponse
        }
        
        // 4. Decode data
        do {
            let result = try JSONDecoder().decode(DeezerResponse.self, from: data)
            return result.data
        } catch {
            throw NetworkError.decodingError
        }
    }
}

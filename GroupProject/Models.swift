//
//  Models.swift
//  GroupProject
//
//  Created by Omila De Silva on 2025-11-05.
//

import Foundation


struct DeezerResponse: Decodable {
    let data: [Track]
    let total: Int
}

struct Track: Decodable, Identifiable {

    let id: Int
    let title: String
    let artist: Artist
    let album: Album
    let duration: Int
    let preview: String?
}
struct Artist: Decodable {
    let name: String
}

struct Album: Decodable {
    let title: String
    let coverMedium: String? // Image URL
}

enum NetworkError: Error, LocalizedError {
    case invalidURL
    case invalidResponse
    case decodingError
    
    var errorDescription: String? {
        switch self {
        case .invalidURL: return "The search query generated an invalid URL."
        case .invalidResponse: return "The server returned a bad response (non-200)."
        case .decodingError: return "Failed to decode the data returned from the server."
        }
    }
}

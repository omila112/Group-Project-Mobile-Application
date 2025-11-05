//
//  SearchViewModel.swift
//  GroupProject
//
//  Created by Omila De Silva on 2025-11-02.
//

import Foundation
import Observation

@Observable
final class SearchViewModel {
    
    enum State {
        case idle
        case loading
        case loaded([Track])
        case error(String)
    }
    
    var state: State = .idle
    var searchText: String = ""
    
    private let api = DeezerAPI()
    
    @MainActor
    func performSearch() async {
        guard !searchText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty else {
            state = .idle
            return
        }
        
        state = .loading
        
        do {
            let tracks = try await api.searchTracks(query: searchText)
            
            if tracks.isEmpty {
                state = .error("No results found for '\(searchText)'")
            } else {
                state = .loaded(tracks)
            }
        } catch let error as NetworkError {
            state = .error(error.localizedDescription)
        } catch {
            state = .error("An unexpected error occurred.")
        }
    }
}

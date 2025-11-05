//
//  SearchView.swift
//  GroupProject
//
//  Created by Omila De Silva on 2025-11-02.
//

import SwiftUI
import Observation

struct SearchView: View {
    
   
    @State private var viewModel = SearchViewModel()
    
    var body: some View {
        NavigationStack {
            contentView
                .searchable(text: $viewModel.searchText, prompt: "Search artists or songs")
                .onChange(of: viewModel.searchText) {
                    Task {
                        // Debounce: wait briefly to avoid excessive API calls
                        try? await Task.sleep(for: .milliseconds(500))
                        if viewModel.searchText == viewModel.searchText {
                            await viewModel.performSearch()
                        }
                    }
                }
                .navigationTitle("Music Search")
        }
    }
    @ViewBuilder
    private var contentView: some View {
        switch viewModel.state {
        case .idle:
            ContentUnavailableView("Start Searching", systemImage: "magnifyingglass", description: Text("Enter an artist or song title."))
            
        case .loading:
            ProgressView("Searching...")
            
        case .loaded(let tracks):
            List(tracks) { track in
                TrackRow(track: track)
            }
            .listStyle(.plain)
            
        case .error(let message):
            ContentUnavailableView("Search Failed", systemImage: "xmark.octagon", description: Text(message))
        }
    }
}

struct TrackRow: View {
    let track: Track
    
    var body: some View {
        HStack(spacing: 12) {
            AsyncImage(url: URL(string: track.album.coverMedium ?? "")) { image in
                image.resizable().scaledToFill()
            } placeholder: {
                Image(systemName: "music.note.list")
                    .resizable()
                    .scaledToFit()
                    .padding(5)
            }
            .frame(width: 50, height: 50)
            .background(Color.gray.opacity(0.2))
            .clipShape(RoundedRectangle(cornerRadius: 8))
            
            VStack(alignment: .leading) {
                Text(track.title).font(.headline).lineLimit(1)
                Text(track.artist.name).font(.subheadline).foregroundColor(.secondary)
            }
            Spacer()
            Text("\(track.duration / 60):\(String(format: "%02d", track.duration % 60))")
                .font(.caption)
                .foregroundColor(.secondary)
        }
    }
}

#Preview {
    SearchView()
}

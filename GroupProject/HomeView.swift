//
//  HomeView.swift
//  GroupProject
//
//  Created by Omila De Silva on 2025-10-28.
//

import SwiftUI

struct HomeView: View {
    
    var homeImageURL2 = Constants.HomeImageUrl
    
    var body: some View {
        VStack {
            AsyncImage(url: URL(string: homeImageURL2)) { image in
                image
                    .resizable()
                    .scaledToFit()
            } placeholder: {
                ProgressView()
            }
            
        }
    }
}

#Preview {
    HomeView()
}

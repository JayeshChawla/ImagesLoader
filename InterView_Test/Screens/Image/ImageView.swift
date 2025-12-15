//
//  ImageView.swift
//  InterView_Test
//
//  Created by Jayesh on 11/12/25.
//

import SwiftUI

struct ImageView: View {
    @StateObject private var viewModel = ImageViewModel()
    @StateObject private var networkMonitor = NetworkMonitor.shared
    
    private var coloums: [GridItem] {
        let count = (isIPad) ?  3 : 2
        return Array(repeating: GridItem(.flexible(), spacing: (isIPad) ? 24 : 16), count: count)
    }
    
    var body: some View {
        VStack {
            if networkMonitor.isConnected {
                ImagesDataView
            } else {
                NoInternetView()
            }
        }
        .navigationTitle("Images")
        .navigationBarTitleDisplayMode(.large)
        .task {
            if networkMonitor.isConnected {
                await viewModel.loadInitalImage()
            }
        }
    }
    
    private var ImagesDataView: some View {
        ScrollView {
            LazyVGrid(columns: coloums, spacing: (isIPad) ? 24 : 16) {
                if !viewModel.imagesLoaded {
                    ForEach(0..<8) { _ in
                        SkeletonView()
                    }
                } else {
                    ForEach(Array(viewModel.imageURLs.enumerated()), id: \.element) {index, url in
                        ImageCell(imageUrl: url)
                            .onAppear {
                                Task {
                                    await viewModel.loadNextPage(currentIndex: index)
                                }
                            }
                    }
                }
            }
            .padding(.top, (isIPad) ? 18 : 10)
            .padding(.horizontal, (isIPad) ? 24 : 16)
        }
    }
}

#Preview {
    ImageView()
}

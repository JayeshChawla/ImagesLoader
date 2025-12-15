//
//  ImageViewModel.swift
//  InterView_Test
//
//  Created by Jayesh on 11/12/25.
//

import Foundation

@MainActor
class ImageViewModel: ObservableObject {
    
    @Published var imageURLs: [String] = []
    
    private var offset = 0
    private let limit = 100
    private var isLoading = false
    private var canLoadMore = true
    
    var imagesLoaded = false
    
    func loadInitalImage() async {
        imagesLoaded = false
        await loadMoreImage()
        imagesLoaded = true
    }
    
    func loadNextPage(currentIndex: Int) async {
        guard NetworkMonitor.shared.isConnected else { return }
        guard currentIndex >= imageURLs.count - ((isIPad) ? 20 : 10) else { return }
        await loadMoreImage()
    }
    
    
    func loadMoreImage() async {
        guard !isLoading, canLoadMore else { return }
        isLoading = true
        do {
            let response = try await ApiManager.shared.reques(model: [ImageItem].self, type: EndPointItem.mediaCoverages(limit: limit, offset: offset))
            let imageUrl = response.map { $0.thumbnail.imageURL }
            
            if imageUrl.isEmpty || offset == 300 {
                canLoadMore = false
            } else {
                self.imageURLs.append(contentsOf: imageUrl)
                offset += limit
            }
        } catch {
            print("API Error:", error)
        }
        isLoading = false
    }
}

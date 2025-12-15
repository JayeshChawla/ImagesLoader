//
//  ImageCatching.swift
//  VasyERP
//
//  Created by Jayesh on 11/12/25.
//

import SwiftUI
import Combine

class ImageLoader: ObservableObject {
    @Published var image: UIImage?

    private var cancellable: AnyCancellable?
    private static let cache: NSCache<NSString, UIImage> = {
        let cache = NSCache<NSString, UIImage>()
        cache.countLimit = 100
        cache.totalCostLimit = 100 * 1024 * 1024
        return cache
    }()

    func load(from url: URL) {
        
        let key = url.absoluteString as NSString
        
        if let cached = ImageLoader.cache.object(forKey: key) {
            self.image = cached
            return
        }

        if let diskData = ImageDiskCache.shared.load(for: url.absoluteString),
           let diskImage = UIImage(data: diskData) {
            
            ImageLoader.cache.setObject(diskImage, forKey: key)
            self.image = diskImage
            return
        }
        
        cancellable = URLSession.shared.dataTaskPublisher(for: url)
            .map { (data, _) -> UIImage? in
                ImageDiskCache.shared.save(data, for: url.absoluteString)
                return UIImage(data: data)
            }
            .replaceError(with: nil)
            .receive(on: DispatchQueue.main)
            .sink { [weak self] downloaded in
                guard let self = self, let downloaded else { return }
                ImageLoader.cache.setObject(downloaded, forKey: key)
                self.image = downloaded
            }
    }

    func cancel() {
        cancellable?.cancel()
    }
}

struct CachedImage: View {
    @StateObject private var loader = ImageLoader()
    let url: String
    var placeholder: Image = Image(systemName: "photo.on.rectangle.angled")

    var body: some View {
        content
            .onAppear {
                if let imgURL = URL(string: url) {
                    loader.load(from: imgURL)
                }
            }
            .onDisappear {
                loader.cancel()
            }
    }

    private var content: some View {
        Group {
            if let img = loader.image {
                Image(uiImage: img)
                    .resizable()
            } else {
                placeholder
                    .resizable()
                    .opacity(0.4)
            }
        }
    }
}


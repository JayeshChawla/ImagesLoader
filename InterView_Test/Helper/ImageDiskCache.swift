//
//  ImageDiskCache.swift
//  InterView_Test
//
//  Created by Jayesh on 13/12/25.
//

import Foundation
import CryptoKit

class ImageDiskCache {

    static let shared = ImageDiskCache()
    private let fileManager = FileManager.default
    private let cacheDirectory: URL

    private init() {
        cacheDirectory = fileManager
            .urls(for: .cachesDirectory, in: .userDomainMask)[0]
            .appendingPathComponent("ImageDiskCache", isDirectory: true)

        if !fileManager.fileExists(atPath: cacheDirectory.path) {
            try? fileManager.createDirectory(
                at: cacheDirectory,
                withIntermediateDirectories: true
            )
        }
    }

    private func fileURL(for key: String) -> URL {
        let filename = key.sha256()
        return cacheDirectory.appendingPathComponent(filename)
    }

    func save(_ data: Data, for key: String) {
        let url = fileURL(for: key)
        try? data.write(to: url)
    }

    func load(for key: String) -> Data? {
        let url = fileURL(for: key)
        return try? Data(contentsOf: url)
    }
}

extension String {
    func sha256() -> String {
        let data = Data(self.utf8)
        let hash = SHA256.hash(data: data)
        return hash.map { String(format: "%02x", $0) }.joined()
    }
}

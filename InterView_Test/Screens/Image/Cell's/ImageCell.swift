//
//  ImageCell.swift
//  InterView_Test
//
//  Created by Jayesh on 11/12/25.
//

import SwiftUI

struct ImageCell: View {
    
    let imageUrl: String
    
    var body: some View {
        VStack {
            CachedImage(url: imageUrl)
                .padding()
        }
        .frame(maxWidth: .infinity)
        .frame(height: (isIPad) ? Globals.getValueAsPerDeviceIpadWidth(280) : Globals.getValueAsPerDeviceWidth(180))
        .background(
            RoundedRectangle(cornerRadius: (isIPad) ? 24 : 16)
                .fill(Color.white)
        )
        .shadow(color: .black.opacity(0.2), radius: 8, x: 0, y: 0)
    }
}

#Preview {
    ImageCell(imageUrl: "")
}

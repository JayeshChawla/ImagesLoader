//
//  NoInternetView.swift
//  InterView_Test
//
//  Created by Jayesh on 14/12/25.
//

import SwiftUI

struct NoInternetView: View {
    var body: some View {
        VStack(spacing: 16) {
            
            Image(systemName: "wifi.slash")
                .font(.system(size: 50))
                .foregroundColor(.gray)
            
            Text("No Internet Connection")
                .font(.headline)
            
            Text("Please check your internet connection.")
                .font(.subheadline)
                .foregroundColor(.secondary)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .padding()
    }
}

#Preview {
    NoInternetView()
}

//
//  SkeletonView.swift
//  InterView_Test
//
//  Created by Jayesh on 13/12/25.
//

import SwiftUI

struct SkeletonView: View {
    var body: some View {
        VStack {
            RoundedRectangle(cornerRadius: 8)
                .fill(Color.gray.opacity(0.3))
                .padding(5)
        }
        .frame(maxWidth: .infinity)
        .frame(height: (isIPad) ? 250 : Globals.getValueAsPerDeviceWidth(180))
        .background(
            RoundedRectangle(cornerRadius: (isIPad) ? 24 : 16)
                .fill(Color.white)
        )
        .redacted(reason: .placeholder)
    }
}

#Preview {
    SkeletonView()
}

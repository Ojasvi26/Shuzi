//
//  TitleSectionView.swift
//  Shuzi
//
//  Created by Ojasvi Hardas on 01/03/26.
//

import SwiftUI

struct TitleSectionView: View {
    let isIPad: Bool
    let linerGradient: LinearGradient = LinearGradient(
        colors: [.indigo, .purple],
        startPoint: .topLeading,
        endPoint: .bottomTrailing
    )
    var body: some View {
        VStack {
            Text("数")
                .font(
                    .system(
                        size: isIPad ? 160 : 80,
                        weight: .bold
                    )
                )
                .padding()
                .background(linerGradient)
                .clipShape(Circle())
                .foregroundStyle(.white)
                .shadow(radius: isIPad ? 10: 5)
            
            Text("Chinese Numbers")
                .font(isIPad ? .largeTitle.bold() : .title.bold())
            
            Text("Learn numbers the fun way!")
                .font(isIPad ? .title2 : .subheadline)
                .foregroundStyle(.secondary)
            
        }.multilineTextAlignment(.center)
    }
}

#Preview {
    VStack {
        TitleSectionView(isIPad: false)
        
        Spacer()
    }
}

#Preview {
    VStack {
        TitleSectionView(isIPad: true)
        
        Spacer()
    }
}

//
//  GradientButton.swift
//  Shuzi
//
//  Created by Ojasvi Hardas on 02/03/26.
//

import SwiftUI

struct GradientButton: View {
    let title: String
    let systemImage: String
    let isIPad: Bool
    let action: () -> Void
    let linearGradient: LinearGradient = LinearGradient(
        colors: [.indigo, .purple],
        startPoint: .topLeading,
        endPoint: .bottomTrailing
    )
    
    var body: some View {
        Button {
            action()
        } label: {
            Label(
                title,
                systemImage: systemImage
            )
            .font(isIPad ? .title.bold() : .headline.bold())
            .frame(maxWidth: .infinity)
            .padding()
            .foregroundStyle(.white)
        }
        .background(linearGradient)
        .clipShape(.rect(cornerRadius: 15))
        .shadow(radius: isIPad ? 5 : 2.5)
    }
}

#Preview {
    GradientButton(
        title: "Start Learning",
        systemImage: "play.fill",
        isIPad: false,
    ){
        
    }
    .padding()
}

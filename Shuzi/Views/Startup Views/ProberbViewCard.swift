//
//  ProberbViewCard.swift
//  Shuzi
//
//  Created by Ojasvi Hardas on 02/03/26.
//

import SwiftUI

struct ProberbViewCard: View {
    let proverbModel: ProverbModel?
    let isLoading: Bool
    let isIPad: Bool
    var body: some View {
        GroupBox {
            VStack{
                Divider()
                
                if isLoading{
                    ProgressView("Welcome! 欢迎 Huānyíng")
                        .controlSize(.regular)
                        .tint(.indigo)
                        .padding(.vertical, 8)
                } else if let proverbModel{
                    ProverbContentView(
                        proverbModel: proverbModel,
                        isIPad: isIPad
                    )
                }else{
                    ProverbContentView(
                        proverbModel: ProverbModel.defaultQuote(),
                        isIPad: isIPad
                    )
                }
            }
        } label: {
            Label(
                "Daily Wisdom",
                systemImage: "wand.and.sparkles"
            )
            .font(.headline)
            .foregroundColor(.indigo)
        }
        .padding(.horizontal)
    }
}

#Preview {
    ProberbViewCard(
        proverbModel: .defaultQuote(),
        isLoading: false,
        isIPad: false
    )
}

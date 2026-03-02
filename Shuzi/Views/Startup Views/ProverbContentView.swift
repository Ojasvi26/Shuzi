//
//  ProverbContentView.swift
//  Shuzi
//
//  Created by Ojasvi Hardas on 02/03/26.
//

import SwiftUI

struct ProverbContentView: View {
    let proverbModel: ProverbModel
    let isIPad: Bool
    var body: some View {
        VStack(spacing: isIPad ? 12 : 8) {
            VStack {
                Text("\"\(proverbModel.proverb)\"")
                    .font(isIPad ? .title : .title3)
                    .foregroundStyle(.primary)
                Text(proverbModel.pinyin)
                    .font(isIPad ? .title2 : .headline)
                    .foregroundStyle(.secondary)
            }
            .onTapGesture {
                SpeechManager.shared.speakChinese(proverbModel.proverb)
            }
            
            Text(proverbModel.translation)
                .font(isIPad ? .title3 : .subheadline)
                .foregroundStyle(.secondary)
                .onTapGesture {
                    SpeechManager.shared.speakEnglish(proverbModel.translation)
                }
        }
        .multilineTextAlignment(.center)
        .frame(maxWidth: .infinity)
        .padding()
    }
}

#Preview {
    ProverbContentView(
        proverbModel: ProverbModel.defaultQuote(),
        isIPad: false
    )
}

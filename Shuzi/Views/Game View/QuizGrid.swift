//
//  QuizGrid.swift
//  Shuzi
//
//  Created by Ojasvi Hardas on 03/03/26.
//

import SwiftUI

struct QuizGrid: View {
    let options: [Option]
    let onAnswerSelect: (Option) -> Void
    
    var body: some View {
        LazyVGrid(columns: [GridItem(), GridItem()], spacing: 16) {
            ForEach(options) {option in
                Button {
                    onAnswerSelect(option)
                } label: {
                    Text("\(option.number)")
                        .font(.largeTitle)
                        .bold()
                        .padding()
                        .frame(maxWidth: .infinity)
                }
                .background(.blue.opacity(0.25))
                .clipShape(.rect(cornerRadius: 20))
            }
        }
    }
}

#Preview {
    QuizGrid(
        options: [Option.one,
                  Option.two,
                  Option.three,
                  Option.four],
        onAnswerSelect: { _ in }
    )
    .padding()
}

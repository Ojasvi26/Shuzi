//
//  ProgressBar.swift
//  Shuzi
//
//  Created by Ojasvi Hardas on 02/03/26.
//

import SwiftUI

struct ProgressBar: View {
    
    let currentQuestion: Int
    let totalQuestions: Int
    let score: Int
    
    var progress: CGFloat {
        totalQuestions > 0 ? CGFloat(currentQuestion) / CGFloat(totalQuestions) : 0
    }
    var scoreProgress: CGFloat {
        totalQuestions > 1 ? CGFloat(score) / CGFloat(totalQuestions - 1) : 0
    }
    
    @State private var isAnimated = false
    
    var body: some View {
        VStack {
            Text("Question \(currentQuestion) out of \(totalQuestions) - \(score) correct")
            
            ZStack {
                ProgressView(value: progress)
                ProgressView(value: scoreProgress)
                    .tint(.red)
            }
        }
    }
}

#Preview {
    ProgressBar(
        currentQuestion: 5,
        totalQuestions: 10,
        score: 2
    )
    .padding()
}

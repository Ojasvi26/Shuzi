//
//  ProgressHeader.swift
//  Shuzi
//
//  Created by Ojasvi Hardas on 02/03/26.
//

import SwiftUI

struct ProgressHeader: View {
    
    let currentQuestion: Int
    let totalQuestions: Int
    let score: Int
    
    var backGround: LinearGradient = LinearGradient(
        colors: [.yellow.opacity(0.25), .orange.opacity(0.25)],
        startPoint: .leading,
        endPoint: .trailing
    )
    
    var body: some View {
        HStack{
            Image(systemName: "trophy.fill")
                .foregroundStyle(.yellow)
            
            Text("Question \(currentQuestion) of \(totalQuestions)")
                .fontWeight(.semibold)
                .foregroundStyle(.primary)
            
            Spacer()
            
            HStack(spacing: 4) {
                Image(systemName: "star.fill")
                    .foregroundStyle(.yellow)
                
                Text("\(score) correct")
                    .fontWeight(.bold)
                    .foregroundStyle(.orange)
            }
            .padding(.horizontal, 12)
            .padding(.vertical, 4)
            .background(backGround, in: Capsule())
            
        }
    }
}

#Preview {
    ProgressHeader(
        currentQuestion: 5,
        totalQuestions: 10,
        score: 3
        
    )
    .padding()
}

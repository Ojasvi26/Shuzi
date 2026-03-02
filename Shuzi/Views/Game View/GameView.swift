//
//  GameView.swift
//  Shuzi
//
//  Created by Ojasvi Hardas on 02/03/26.
//

import SwiftUI

struct GameView: View {
    
    @State private var vm = GameViewModel()
    @AppStorage("showPinyin") private var showPinyin: Bool = true
    
    @Binding var path: [Destination]
    
    var body: some View {
        VStack{
            Text("Progress Bar")
            
            Spacer()
            Text("Number Display")
            
            Spacer()
            
            Text("Quiz Grid")
            
        }
    }
}

#Preview {
    GameView(path: .constant([]))
}

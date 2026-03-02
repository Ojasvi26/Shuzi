//
//  StartupView.swift
//  Shuzi
//
//  Created by Ojasvi Hardas on 27/02/26.
//

import SwiftUI

struct StartupView: View {
    
    @State private var vm = StartupViewModel()
    @State private var path: [Destination] = []
    
    // to addapt iPad, visionOs - we need enviornment variable
    
    @Environment(\.horizontalSizeClass) var horizontalSizeClass
    @Environment(\.verticalSizeClass) var verticalSizeClass
    
    //we recognize iPad is
    var isIPad: Bool {
        horizontalSizeClass == .regular && verticalSizeClass == .regular
    }
    
    var body: some View {
        NavigationStack(path: $path ) {
            VStack {
                
                //MARK: Title
                TitleSectionView(isIPad: isIPad)
                
                Spacer()
                
                //MARK: Proverb Card
                ProberbViewCard(
                    proverbModel: vm.proverbModel,
                    isLoading: vm.isLoading,
                    isIPad: isIPad
                )
                Spacer()
                
                //MARK: Start Button
                GradientButton(
                    title: "Start Learning",
                    systemImage: "play.fill",
                    isIPad: false,
                ){
                    path.append(Destination.game)
                }
            }
            .padding()
            .navigationDestination(for: Destination.self) { destination in
                switch destination{
                case .game:
                   GameView(path: $path)
                }
            }
//            .task {
//                await vm.fetchQutoes()
//                
//                if let proverbModel = vm.proverbModel{
//                    SpeechManager.shared.speakChinese(proverbModel.proverb)
//                    SpeechManager.shared.speakEnglish(proverbModel.translation)
//                }
//                
//            }
        }
    }
}

#Preview {
    StartupView()
}

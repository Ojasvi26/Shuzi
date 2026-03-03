//
//  NumberDisplay.swift
//  Shuzi
//
//  Created by Ojasvi Hardas on 02/03/26.
//

import SwiftUI

struct NumberDisplay: View {
    let number: Option
    let showPinyin: Bool
    let onPlayAudio: () -> Void
    let onTogglePinyin: () -> Void
    
    @Environment(\.horizontalSizeClass) var horizontalSizeClass
    @Environment(\.verticalSizeClass) var verticalSizeClass
    
    var isIPad: Bool{
        horizontalSizeClass == .regular && verticalSizeClass == .regular
    }
    
    
    var body: some View {
        GroupBox {
            VStack{
                Text(number.chinese)
                    .font(.system(size: 80, weight: .bold))
                    .foregroundStyle(
                        LinearGradient(
                            colors: [.indigo, .blue],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                Text(number.pinyin)
                    .font(.title2)
                    .opacity(showPinyin ? 1 : 0)

                Text("What is this Number ?")

            }
        } label: {
            HStack{
                Button{
                    onTogglePinyin()
                }label: {
                    Label("PinYin", systemImage: showPinyin ? "eye" : "eye.slash")
                }
                .buttonStyle(.borderedProminent)
                .font(.subheadline)
                Spacer()
                
                Button{
                    onPlayAudio()
                }label: {
                   Image(systemName: "speaker.wave.2.fill")
                }

            }
            .buttonStyle(.borderedProminent)
            .tint(.indigo)
           
        }
        

    }
}

#if os(visionOS)
#Preview("Vision Preview", windowStyle: .automatic){
    NumberDisplay(
        number: Option.one,
        showPinyin: true,
        onPlayAudio: { print("Play Audio")},
        onTogglePinyin: {}
    )
    .padding()
}
#else
#Preview("Default Preview"){
    NumberDisplay(
        number: Option.one,
        showPinyin: true,
        onPlayAudio: { print("Play Audio") },
        onTogglePinyin: {}
    )
    .padding()
}
#endif


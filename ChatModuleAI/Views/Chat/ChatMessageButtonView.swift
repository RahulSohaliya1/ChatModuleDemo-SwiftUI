//
//  ChatMessageButtonView.swift
//  ChatModuleAI
//
//  Created by DREAMWORLD on 17/07/25.
//

import SwiftUI

struct ChatMessageButtonView: View {
    var onTap: () -> Void
    
    var body: some View {
        Button(action: onTap) {
            ZStack {
                HStack {
                    Image("ic_loading")
                        .resizable()
                        .frame(width: 14, height: 14)
                        .padding(.leading, 4)
                    
                    Spacer()
                }
                
                Text("Message Sean")
                    .font(.ntNeussMedium(size: 12))
                    .foregroundColor(Color(hex: "#444444"))
            }
            .padding(.horizontal)
            .frame(height: 48)
            .background(Color(hex: "#F5F5F5"))
            .clipShape(Capsule())
        }
        .padding(.horizontal, 68)
        .padding(.bottom, 30)
    }
}

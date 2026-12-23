//
//  ChatTopHeaderView.swift
//  ChatModuleAI
//
//  Created by DREAMWORLD on 17/07/25.
//

import SwiftUI

struct ChatTopHeaderView: View {
    var body: some View {
        HStack {
            Button(action: {
                // Back action
            }) {
                Image("ic_back")
                    .resizable()
                    .frame(width: 24, height: 24)
            }
            
            Spacer()
            
            Image("ic_avatar")
                .resizable()
                .scaledToFill()
                .frame(width: 36, height: 36)
                .clipShape(Circle())
            
            Spacer()
            
            Button(action: {
                // Menu action
            }) {
                Image("ic_dot_menu")
                    .resizable()
                    .frame(width: 24, height: 24)
            }
        }
        .padding(.horizontal, 12)
        .padding(.vertical, 10)
        .background(Color.topNotchGray)
        .clipShape(Capsule())
        .padding(.top, 10)
        .padding(.horizontal)
    }
}

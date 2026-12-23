//
//  EmptyChatView.swift
//  ChatModuleAI
//
//  Created by DREAMWORLD on 17/07/25.
//

import SwiftUI

struct EmptyChatView: View {
    var body: some View {
        VStack(spacing: 16) {
            HStack(spacing: -12) {
                Image("ic_avatar")
                    .resizable()
                    .scaledToFill()
                    .frame(width: 48, height: 48)
                    .clipShape(Circle())
                
                Image("ic_blurAvatar")
                    .resizable()
                    .scaledToFill()
                    .frame(width: 48, height: 48)
                    .clipShape(Circle())
            }
            
            Text("This could be the beginning of\nsomething good.")
                .font(.ntNeussMedium(size: 14))
                .foregroundColor(Color.emptyCenterTxt)
                .multilineTextAlignment(.center)
        }
    }
}

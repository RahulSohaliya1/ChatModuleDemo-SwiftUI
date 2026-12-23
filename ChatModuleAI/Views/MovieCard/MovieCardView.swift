//
//  MovieCardView.swift
//  ChatModuleAI
//
//  Created by DREAMWORLD on 18/07/25.
//

import SwiftUI

struct MovieCardView: View {
    let appearance: MessageAppearance
    let isSender: Bool
    
    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            // Card
            VStack(alignment: .leading, spacing: 6) {
                HStack(spacing: 12) {
                    Image("arrival_thumbnail")
                        .resizable()
                        .aspectRatio(contentMode: .fill)
                        .frame(width: 64, height: 64)
                        .clipShape(MessageBubbleShape(appearance: appearance, isSender: isSender, cornerRadius: 8))
                    
                    Image("ic_video")
                        .resizable()
                        .frame(width: 24, height: 24)
                        .padding(.leading, 24)
                        .padding(.top, -28)
                }
                
                Spacer()
                
                VStack(alignment: .leading, spacing: 2) {
                    Text("Arrival")
                        .font(.timesNowSemiLight(size: 14))
                        .foregroundColor(.white)
                    Text("Movie")
                        .font(.ntNeussMedium(size: 12))
                        .foregroundColor(.white)
                }
                .padding(.top, 16)
            }
            .padding(14)
            .background(Color.movieCardBG)
            .clipShape(MessageBubbleShape(appearance: appearance, isSender: isSender, cornerRadius: 18))
        }
        .padding(.vertical, 0)
    }
}

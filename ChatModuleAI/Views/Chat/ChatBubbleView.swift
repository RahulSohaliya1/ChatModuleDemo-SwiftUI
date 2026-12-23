//
//  ChatBubbleView.swift
//  ChatModuleAI
//
//  Created by DREAMWORLD on 18/07/25.
//

import SwiftUI

struct ChatBubbleView: View {
    let message: ChatMessage
    let appearance: MessageAppearance
    
    var body: some View {
        VStack(alignment: message.isSender ? .trailing : .leading, spacing: 0) {
            // Typing Indicator (Receiver Only)
            if message.isTypingIndicator {
                HStack {
                    if message.isSender {
                        Spacer()
                    }
                    
                    TypingIndicatorView()
                        .padding(.horizontal, 14)
                        .padding(.vertical, 16)
                        .background(Color.white)
                        .clipShape(
                            MessageBubbleShape(appearance: .onlyMessage, isSender: false, cornerRadius: 18)
                        )
                        .overlay(
                            MessageBubbleShape(appearance: .onlyMessage, isSender: false, cornerRadius: 18)
                                .stroke(Color(hex: "#EEEEEE"), lineWidth: 1)
                        )
                        .frame(maxWidth: UIScreen.main.bounds.width * 0.7, alignment: .leading)
                    
                    if !message.isSender {
                        Spacer()
                    }
                }
            }
            
            // Regular text message
            else if !message.includesMovieCard {
                HStack {
                    if message.isSender {
                        Spacer()
                        Text(message.text)
                            .font(.ntNeussMedium(size: 14))
                            .padding(.horizontal, 14)
                            .padding(.vertical, 10)
                            .background(Color(hex: "#F9F9F9"))
                            .foregroundColor(Color(hex: "#1E1E1C"))
                            .clipShape(MessageBubbleShape(appearance: appearance, isSender: message.isSender, cornerRadius: 18))
                            .frame(maxWidth: UIScreen.main.bounds.width * 0.7, alignment: .trailing)
                    } else {
                        Text(message.text)
                            .font(.ntNeussMedium(size: 14))
                            .padding(.horizontal, 14)
                            .padding(.vertical, 10)
                            .background(Color.white)
                            .foregroundColor(Color(hex: "#1E1E1C"))
                            .clipShape(MessageBubbleShape(appearance: appearance, isSender: message.isSender, cornerRadius: 18))
                            .overlay(
                                MessageBubbleShape(appearance: appearance, isSender: message.isSender, cornerRadius: 18)
                                    .stroke(Color(hex: "#EEEEEE"), lineWidth: 1)
                            )
                            .frame(maxWidth: UIScreen.main.bounds.width * 0.7, alignment: .leading)
                        Spacer()
                    }
                }
            }
            
            // Movie card
            if message.includesMovieCard {
                HStack {
                    if message.isSender { Spacer() }
                    MovieCardView(
                        appearance: appearance,
                        isSender: message.isSender
                    )
                    .padding(.top, 0)
                    .frame(maxWidth: UIScreen.main.bounds.width * 0.7, alignment: message.isSender ? .trailing : .leading)
                    if !message.isSender { Spacer() }
                }
            }
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 0)
    }
}

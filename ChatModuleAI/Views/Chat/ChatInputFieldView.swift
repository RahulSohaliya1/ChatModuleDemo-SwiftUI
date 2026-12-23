//
//  ChatInputFieldView.swift
//  ChatModuleAI
//
//  Created by DREAMWORLD on 17/07/25.
//

import SwiftUI

struct ChatInputFieldView: View {
    @Binding var messageText: String
    @FocusState.Binding var isFocused: Bool
    var onSend: () -> Void
    
    var body: some View {
        HStack(alignment: .bottom, spacing: 8) {
            Image("ic_loading")
                .resizable()
                .frame(width: 18, height: 18)
                .padding(.leading, 4)
                .padding(.bottom, 6)
            
            ZStack(alignment: .leading) {
                if messageText.isEmpty {
                    Text("Message Sean")
                        .padding(.horizontal, 2)
                        .padding(.vertical, 6)
                        .foregroundColor(Color(hex: "#1E1E1C"))
                        .font(.custom("NTNeuss-Regular", size: 14))
                }
                
                ExpandingTextView(text: $messageText)
                    .focused($isFocused)
            }
            
            Button(action: onSend) {
                Image("ic_send")
                    .resizable()
                    .frame(width: 20, height: 20)
                    .padding(.trailing, 4)
                    .padding(.bottom, 5)
            }
            .disabled(messageText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
            .opacity(messageText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty ? 0.3 : 1)
        }
        .frame(minHeight: 30)
        .padding(10)
        .background(Color(hex: "#F5F5F5"))
        .cornerRadius(24)
        .padding(.horizontal, 16)
        .padding(.bottom, 16)
    }
}

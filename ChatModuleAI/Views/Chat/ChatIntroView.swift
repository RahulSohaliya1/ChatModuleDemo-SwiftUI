//
//  ChatIntroView.swift
//  ChatModuleAI
//
//  Created by DREAMWORLD on 17/07/25.
//

import SwiftUI

struct ChatIntroView: View {
    @StateObject private var viewModel = ChatViewModel()
    @FocusState private var isTextFieldFocused: Bool
    
    var body: some View {
        VStack {
            ChatTopHeaderView()
            
            if viewModel.messages.isEmpty {
                Spacer()
                EmptyChatView()
                Spacer()
            } else {
                ScrollViewReader { proxy in
                    ScrollView {
                        VStack(spacing: 4) {
                            ForEach(viewModel.messages.indices, id: \.self) { index in
                                let msg = viewModel.messages[index]
                                let previousMessage = index > 0 ? viewModel.messages[index - 1] : nil
                                
                                if let prev = previousMessage,
                                   prev.isSender != msg.isSender {
                                    Spacer().frame(height: 8)
                                }
                                let appearance = viewModel.appearanceForMessage(at: index, in: viewModel.messages)
                                ChatBubbleView(message: msg, appearance: appearance)
                                    .id(msg.id)
                            }
                        }
                        .padding(.vertical, 10)
                        
                    }
                    .onChange(of: viewModel.messages) { _, _ in
                        if let last = viewModel.messages.last {
                            withAnimation {
                                proxy.scrollTo(last.id, anchor: .bottom)
                            }
                        }
                    }
                    .onChange(of: isTextFieldFocused) { focused in
                        if focused, let last = viewModel.messages.last {
                            DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
                                withAnimation {
                                    proxy.scrollTo(last.id, anchor: .center)
                                }
                            }
                        }
                    }
                }
            }
            
            ZStack {
                if viewModel.isTyping || !viewModel.messageText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {
                    ChatInputFieldView(messageText: $viewModel.messageText, isFocused: $isTextFieldFocused) {
                        viewModel.sendMessage()
                    }
                } else {
                    ChatMessageButtonView {
                        DispatchQueue.main.async {
                            isTextFieldFocused = true
                            viewModel.isTyping = true
                        }
                    }
                }
            }
            .animation(.easeInOut(duration: 0.25), value: viewModel.isTyping || !viewModel.messageText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
        }
        .background(Color.bgcolor.ignoresSafeArea())
        .onTapGesture {
            if viewModel.messageText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {
                withAnimation {
                    isTextFieldFocused = false
                    viewModel.isTyping = false
                }
            } else {
                isTextFieldFocused = false
            }
        }
        .overlay(
            Group {
                if !isTextFieldFocused {
                    VStack {
                        Spacer()
                        Image("ic_arrow_up")
                            .resizable()
                            .frame(width: 24, height: 8)
                            .padding(.bottom, UIScreen.main.bounds.height <= 667 ? 8 : 0)
                    }
                }
            }
        )
    }
}




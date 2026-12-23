//
//  MessageModel.swift
//  ChatModuleAI
//
//  Created by DREAMWORLD on 17/07/25.
//

import Foundation

struct ChatMessage: Identifiable, Equatable {
    let id = UUID()
    let text: String
    let isSender: Bool
    var includesMovieCard = false
    var isTypingIndicator = false
    
    static func == (lhs: ChatMessage, rhs: ChatMessage) -> Bool {
        lhs.id == rhs.id
    }
}

//
//  Extensions.swift
//  ChatModuleAI
//
//  Created by DREAMWORLD on 18/07/25.
//

import Foundation
import SwiftUI

struct MessageBubbleShape: Shape {
    let appearance: MessageAppearance
    let isSender: Bool
    let cornerRadius: CGFloat
    
    func path(in rect: CGRect) -> Path {
        var corners: UIRectCorner = []
        
        if isSender {
            switch appearance {
            case .firstMessage:
                corners = [.topRight, .bottomLeft, .topLeft]
            case .lastMessage:
                corners = [.bottomRight, .bottomLeft, .topLeft]
            case .onlyMessage:
                corners = [.topRight, .bottomLeft, .topLeft, .bottomRight]
            case .middleMessage:
                corners = [.bottomLeft, .topLeft]
            }
        } else {
            switch appearance {
            case .firstMessage:
                corners = [.topRight, .topLeft, .bottomRight]
            case .lastMessage:
                corners = [.topRight, .bottomRight, .bottomLeft]
            case .onlyMessage:
                corners = [.topRight, .bottomLeft, .topLeft, .bottomRight]
            case .middleMessage:
                corners = [.topRight, .bottomRight]
            }
        }
        
        let path = UIBezierPath(
            roundedRect: rect,
            byRoundingCorners: corners,
            cornerRadii: CGSize(width: cornerRadius, height: cornerRadius)
        )
        return Path(path.cgPath)
    }
}

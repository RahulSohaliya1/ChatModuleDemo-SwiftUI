//
//  ChatViewModel.swift
//  ChatModuleAI
//
//  Created by DREAMWORLD on 18/07/25.
//

import SwiftUI
import Combine

class ChatViewModel: ObservableObject {
    @Published var messageText: String = ""
    @Published var messages: [ChatMessage] = []
    @Published var unusedBotResponses: [String] = []
    @Published var isTyping: Bool = false
    @Published var botMessageCount: Int = 0
    private var botResponsesQueue: [() -> Void] = []
    private var isResponding = false
    
    var botResponses = [
        "Sounds good!",
        "Let me check my schedule.",
        "Sure, I’m in!",
        "What time were you thinking?",
        "Can’t wait to hang out!",
        "Absolutely!",
        "Let’s do it.",
        "I’ll bring snacks!",
        "Just got home.",
        "I'm grabbing coffee now.",
        "Let me know when you're free.",
        "Where should we meet?",
        "That works perfectly.",
        "I’ve missed our hangouts.",
        "Want to try that new place?",
        "Give me 10 mins.",
        "Almost ready!",
        "Just finishing something up.",
        "See you soon?",
        "I'll be there!",
        "Bring your laptop?",
        "Weather looks great today.",
        "Sounds like a plan!",
        "Can’t wait to catch up.",
        "Let’s make it happen.",
        "How’s your day so far?",
        "Just woke up, haha.",
        "I’ll check with someone and let you know.",
        "Might run a bit late.",
        "I’m free all day!",
        "What’s the vibe today?",
        "You reading anything good lately?",
        "Let’s go for a walk too.",
        "Let’s chill at the park maybe.",
        "We still on for later?",
        "I’m good with whatever.",
        "Feeling like something sweet.",
        "I could use a latte!",
        "Let’s plan a longer hang next time.",
        "Missed this energy.",
        "Okay cool!",
        "Awesome, I’m in.",
        "I'll message when I leave.",
        "Totally down.",
        "I'm excited already!",
        "We should do this more.",
        "I’m free after 5.",
        "Can you send me the address?",
        "I’ll grab us a table.",
        "Love that idea!",
        "Just text me when you're close.",
        "Sounds like a fun idea.",
        "Count me in.",
        "Thanks for the reminder!",
        "Haha that’s so us.",
        "I needed this today.",
        "Let’s catch up on everything.",
        "Tell me everything later!",
        "You're reading my mind.",
        "Let's keep it chill.",
        "I’m at the usual spot.",
        "Meet you in 15?",
        "Let’s switch it up this time.",
        "You pick the place.",
        "Let’s keep it simple.",
        "I’m hungry already.",
        "I’m in a good mood today!",
        "Needed some good company.",
        "It’s been a while.",
        "Wanna try that rooftop spot?",
        "Heard there's live music nearby.",
        "Hope the line isn't long.",
        "Got any podcast recs?",
        "We should do brunch sometime.",
        "This week has been hectic.",
        "I could use a mental break.",
        "I’ll leave in a bit.",
        "You always have the best plans.",
        "Let’s try somewhere new.",
        "How’s your week been?",
        "Do you want to stay in instead?",
        "Craving bubble tea.",
        "I’ll call you when I’m close.",
        "I’ll be quick!",
        "Got caught up with work.",
        "Traffic is wild today.",
        "Looking forward to it.",
        "Let’s pick a time now.",
        "Want to do something spontaneous?",
        "I’m flexible today.",
        "I’m already on the way.",
        "Hope you’re doing well!",
        "Let’s get dessert after.",
        "Want to bring your dog?",
        "Let’s hang by the lake.",
        "Got any music recs?",
        "You’re always on time!",
        "I’m running errands first.",
        "Let’s make it a long one.",
        "I’ll grab drinks!",
        "Let’s meet halfway?",
        "It’s a beautiful day!",
        "I’ll see if anyone else is free.",
        "Just need a break today.",
        "I’m so ready for this.",
        "Let’s start a new tradition."
    ]
    
    init() {
        unusedBotResponses = botResponses.shuffled()
    }
    
    func sendMessage() {
        let trimmed = messageText.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else { return }
        
        messages.append(ChatMessage(text: trimmed, isSender: true))
        messageText = ""
        
        // Enqueue response
        botResponsesQueue.append { [weak self] in self?.respondToUser() }
        processBotResponseQueue()
    }
    
    private func respondToUser() {
        if unusedBotResponses.isEmpty {
            unusedBotResponses = botResponses.shuffled()
        }
        
        let includesCard = botMessageCount % 2 == 1
        botMessageCount += 1
        
        if includesCard {
            messages.append(ChatMessage(text: "Let’s watch this?", isSender: false))
        }
        
        let response = unusedBotResponses.removeFirst()
        messages.append(ChatMessage(text: response, isSender: false, includesMovieCard: includesCard))
    }
    
    private func processBotResponseQueue() {
        guard !isResponding, !botResponsesQueue.isEmpty else { return }
        
        isResponding = true
        
        // Add typing indicator
        messages.append(ChatMessage(text: "", isSender: false, isTypingIndicator: true))
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
            // Remove typing indicator
            if let index = self.messages.firstIndex(where: { $0.isTypingIndicator }) {
                self.messages.remove(at: index)
            }
            
            // Dequeue and execute response
            let task = self.botResponsesQueue.removeFirst()
            task()
            
            self.isResponding = false
            // Continue processing if more messages are queued
            self.processBotResponseQueue()
        }
    }
    
    func appearanceForMessage(at index: Int, in messages: [ChatMessage]) -> MessageAppearance {
        let current = messages[index]
        let previous = index > 0 ? messages[index - 1] : nil
        let next = index < messages.count - 1 ? messages[index + 1] : nil
        
        let isPreviousSame = previous?.isSender == current.isSender
        let isNextSame = next?.isSender == current.isSender
        
        switch (isPreviousSame, isNextSame) {
        case (false, false): return .onlyMessage
        case (false, true): return .firstMessage
        case (true, false): return .lastMessage
        case (true, true): return .middleMessage
        }
    }
}

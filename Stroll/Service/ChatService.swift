//
//  ChatService.swift
//  Stroll
//
//  Created by Abhishek Saralaya on 26/09/25.
//

import SwiftUI

protocol ChatService {
    func fetchChats() async -> [Chat]
}


class MockChatService: ChatService {
    func fetchChats() async -> [Chat] {
        let delay = UInt64.random(in: 100_000_000...1_000_000_000)
        try? await Task.sleep(nanoseconds: delay)
        return [
            Chat(
                id: 0,
                name: "Jessica",
                profileImage: "profilePhoto1",
                message:  "00:58",
                time:"6:21 pm",
                messageType: .voice,
                badge: "⭐",
                tag: nil
            ),
            Chat(
                id: 1,
                name: "Amanda",
                profileImage: "profilePhoto2",
                message: "Lol I love house music too",
                time: "6:21 pm",
                messageType: .text,
                badge: nil,
                tag: "Your move"
            ),
            Chat(
                id: 3,
                name: "Sila",
                profileImage: "profilePhoto3",
                message: "You: I love the people there tbh, have you been?",
                time: "Wed",
                messageType: .text,
                badge: nil,
                tag: nil
            ),
            Chat(
                id: 4,
                name: "Marie",
                profileImage: "profilePhoto4",
                message: "Hahaha that’s interesting, it does seem like people here are startin...",
                time: "6:21 pm",
                messageType: .text,
                badge: "4",
                tag: "Your move"
            ),
            Chat(
                id: 5,
                name: "Malte",
                profileImage: "profilePhoto5",
                message: "Lol I love house music too",
                time: "5:15 pm",
                messageType: .text,
                badge: nil,
                tag: "Your move"
            ),
            Chat(
                id: 6,
                name: "Eric",
                profileImage: "profilePhoto6",
                message: "You: I love the people there tbh, have you been?",
                time: "1:15 pm",
                messageType: .text,
                badge: nil,
                tag: nil
            )
            
        ]
    }
}

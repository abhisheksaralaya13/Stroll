//
//  ChatsViewModel.swift
//  Stroll
//
//  Created by Abhishek Saralaya on 26/09/25.
//

import Combine

class ChatsViewModel: ObservableObject {
    @Published var chats: [Chat] = []
    @Published var isLoading: Bool = true
    let chatService: ChatService

    init(chatService: ChatService) {
        self.chatService = chatService
        loadChats()
    }

    func loadChats() {
        isLoading = true
        Task {
            let chats = await self.chatService.fetchChats()
            await MainActor.run {
                self.chats = chats
            }
        }
        isLoading = false
    }
}

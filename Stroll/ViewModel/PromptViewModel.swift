//
//  PromptViewModel.swift
//  Stroll
//
//  Created by Abhishek Saralaya on 26/09/25.
//

import Combine

class PromptViewModel: ObservableObject {
    @Published var prompts: [Prompt] = []
    @Published var isLoading: Bool = true
    let promptService: PromptService

    init(promptService: PromptService) {
        self.promptService = promptService
        loadPrompts()
    }

    func loadPrompts() {
        isLoading = true
        Task {
            let prompts = await self.promptService.fetchPrompts()
            await MainActor.run {
                self.prompts = prompts
            }
        }
        isLoading = false
    }
}

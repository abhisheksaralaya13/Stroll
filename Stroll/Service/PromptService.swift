//
//  PromptService.swift
//  Stroll
//
//  Created by Abhishek Saralaya on 26/09/25.
//


import SwiftUI

protocol PromptService {
    func fetchPrompts() async -> [Prompt]
}


class MockPromptService: PromptService {
    func fetchPrompts() async -> [Prompt] {
        let delay = UInt64.random(in: 100_000_000...1_000_000_000)
        try? await Task.sleep(nanoseconds: delay)
        return [
            Prompt(id: 0,
                   name: "Amanda, 22",
                   question: "What is your most favorite childhood memory?",
                   image: "profilePhoto2",
                   highlight: false),
            Prompt(id: 1,
                   name: "Malte, 31",
                   question: "What is the most important quality in friendships to you?",
                   image: "profilePhoto5",
                   highlight: true),
            Prompt(id: 2,
                   name: "Ella, 27",
                   question: "If you could choose to have one superpower, what would it be?",
                   image: "profilePhoto6",
                   highlight: true),
            Prompt(id: 3,
                   name: "Jane, 28",
                   question: "What is the most important quality in friendships to you?",
                   image: "profilePhoto3",
                   highlight: false)

        ]
    }
}

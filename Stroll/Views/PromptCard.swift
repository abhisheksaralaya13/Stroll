//
//  PromptCard.swift
//  Stroll
//
//  Created by Abhishek Saralaya on 26/09/25.
//

import SwiftUI

struct PromptCard: View {
    var name: String
    var question: String
    var image: String
    var highlight: Bool
    
    private var profileImage = Image("")
    
    init(name: String, question: String, image: String, highlight: Bool) {
        self.name = name
        self.question = question
        self.image = image
        self.highlight = highlight
        
        if let uiImage = UIImage(named: "\(image).jpg") {
            self.profileImage = Image(uiImage: uiImage)
        }
    }
    
    var body: some View {
        VStack(alignment: .center, spacing: 6) {
            Spacer()
            if highlight {
                Text("  📣 They made a move!  ")
                    .frame(height: 20)
                    .font(.system(size: 9, weight: .semibold))
                    .background(Color(.systemBackground))                .clipShape(.capsule)
                Spacer()
                    .frame(height: 50)
            } else {
                Spacer()
                    .frame(height: 70)
            }
            Text("Tap to answer")
                .font(.system(size: 10, weight: .bold))
                .foregroundStyle(.primary)
                .opacity(0.2)
            Spacer()
            Text(name)
                .font(.system(size: 15, weight: .bold))
                .foregroundColor(.primary)
            Text(question)
                .font(.system(size: 10, weight: .regular))
                .multilineTextAlignment(.center)
                .foregroundColor(.primary)
                .padding(.horizontal, 8)
            Spacer()
        }
        .frame(width: 145, height: 205)
        .background(
            profileImage
                .resizable()
                .blur(radius: 20)
        )
        .cornerRadius(20)
    }
}

#Preview {
    PromptCard(name: "Jane, 28",
               question: "What is the most important quality in friendships to you?",
               image: "profilePhoto4", highlight: true)
}

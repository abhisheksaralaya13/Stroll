//
//  ChatRow.swift
//  Stroll
//
//  Created by Abhishek Saralaya on 26/09/25.
//

import SwiftUI

struct ChatRow: View {
    var chat: Chat
    private var tagText: String = ""
    private var tagColor: Color = .white
    private var image: Image = Image("profilePhoto")
    
    init(chat: Chat) {
        self.chat = chat
        if chat.id == 0 {
            tagText = "New Chat"
            tagColor = Color(hex: "#42406F")
        } else {
            tagText = chat.tag ?? ""
            tagColor = Color.gray.opacity(0.3)
        }
        if let uiImage = UIImage(named: "\(chat.profileImage).jpg") {
            image = Image(uiImage: uiImage)
        }
    }
    var body: some View {
        HStack {
//            Circle()
//                .fill(Color.gray)
//                .frame(width: 48, height: 48)
//
            image
                .resizable()
                .frame(width: 51, height: 53)
                .clipShape(Circle())
                .padding(.leading, 4)
            VStack(alignment: .leading, spacing: 4) {
                HStack {
                    Text(chat.name)
                        .font(.headline)
                        .foregroundStyle(.primary)
                        
                    if tagText != "" {
                        Text(tagText)
                            .frame(height: 16)
                            .font(.caption2)
                            .padding(.horizontal, 6)
                            .padding(.vertical, 2)
                            .background(tagColor)
                            .cornerRadius(10)
                    }
                }
                if chat.messageType == .voice {
                    HStack {
                        Text(Image(systemName: "mic.fill"))
                            .foregroundStyle(Color(hex:" B5B2FF"))
                        Spacer()
                        Text(Image(systemName: "waveform"))
                            .foregroundStyle(Color(hex:" B5B2FF"))
                        Spacer()
                        Text(chat.message).fontWeight(.heavy)                   .foregroundStyle(Color(hex:" B5B2FF"))
                        Spacer().padding(.leading)
                    }
                } else {
                    Text(chat.message)
                        .lineLimit(1)
                        .foregroundColor(.gray)
                        .font(.subheadline)
                }
            }
            
            Spacer()
            
            VStack(alignment: .trailing, spacing: 4) {
                Text(chat.time)
                    .font(.caption)
                    .foregroundColor(.gray)
                if let badge = chat.badge {
                    Text(badge)
                        .font(.caption2.bold())
                        .foregroundColor(.primary)
                        .padding(6)
                        .background(Circle().fill(Color(hex:" B5B2FF")))
                }
            }
        }
        .padding(.vertical, 6)
        .listRowBackground(Color(.systemBackground))
    }
}

#Preview {
    ChatRow(chat: Chat(id:0,name: "Jessica",
            profileImage: "profilePhoto3",
            message: "00:58",
            time: "6:21 pm",
            messageType: .voice,
                 badge: "⭐", tag: nil))
}

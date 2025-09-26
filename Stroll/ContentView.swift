//
//  ContentView.swift
//  Stroll
//
//  Created by Abhishek Saralaya on 25/09/25.
//

import SwiftUI
import SwiftData

struct ContentView: View {
    private var image = Image("")
    var score: Int = 90
    
    
    @ObservedObject private var chatViewModel: ChatsViewModel
    @ObservedObject private var promptViewModel: PromptViewModel
    
    init(chatViewModel: ChatsViewModel, promptViewModel: PromptViewModel) {
        self.chatViewModel = chatViewModel
        self.promptViewModel = promptViewModel
        
        if let uiImage = UIImage(named: "profilePhoto.jpg") {
            image = Image(uiImage: uiImage)
        }
    }
    
    var chats: [Chat] {
        return chatViewModel.chats
    }
    
    var body: some View {
        VStack(spacing: 0) {
            
            // MARK: - Your Turn Section
            VStack(alignment: .leading, spacing: 8) {
                HStack {
                    VStack(alignment: .leading) {
                        HStack {
                            Text("Your Turn")
                                .font(.title2.bold())
                                .foregroundColor(.primary)
                            
                            Text("7")
                                .font(.caption)
                                .frame(width: 20, height: 20)
                                .background(Color(hex:" B5B2FF"))
                                .background(in: .circle)
//                                .clipShape(Circle())
                        }
                        
                        Text("Make your move, they are waiting 🎵")
                            .font(.caption)
                            .italic()
                            .foregroundColor(.primary)
                    }
                    
                    Spacer()
                        .frame(height: 20)
                    
                    ZStack {
                        // Background circular progress ring
                        Circle()
                            .trim(from: 0, to: 0.9) // control progress here
                            .stroke(
                                AngularGradient(
                                    gradient: Gradient(colors: [.green, .purple]),
                                    center: .center
                                ),
                                style: StrokeStyle(lineWidth: 6, lineCap: .round)
                            )
                            .rotationEffect(.degrees(90)) // start from top
                        
                        // Profile photo
                        image
                            .resizable()
                            .scaledToFill()
                            .clipShape(Circle())
                            .frame(width: 50, height: 50)
                        
                            Spacer()
                            Text("\(score)")
                            .font(.subheadline)
                                .fontWeight(.bold)
                                .padding(.horizontal, 10)
                                .padding(.vertical, 4)
                                .background(Color(.systemBackground).opacity(0.9))
                                .cornerRadius(10)
                                .foregroundColor(.primary)
                                .offset(y: 30) // move below circle
                                .frame(width: 50, height: 10)
                    }
                    .frame(width: 50, height: 50, alignment: .trailing)
                }
                
                Spacer()
                    .frame(height: 20)
                
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 16) {
                        ForEach(promptViewModel.prompts) { prompt in
                            PromptCard(name: prompt.name, question: prompt.question, image: prompt.image, highlight: prompt.highlight)
                        }
                    }
                }
            }
            .padding()
            
            Divider().background(Color.gray.opacity(0.4))
            
            // MARK: - Chats Section
            VStack(alignment: .leading, spacing: 8) {
                CustomTabView()
                
                Text("The ice is broken. Time to hit it off")
                    .font(.caption)
                    .italic()
                    .foregroundColor(.primary)
                    .padding(.horizontal)
            }
            .padding(.horizontal, 0)
            .padding(.top, 8)
            
            // Chat List
            List {
                ForEach(chats) { chat in
                    ChatRow(chat: chat)
                }
            }
            .padding(.horizontal, -8)
            .listStyle(.plain)
            .background(Color(.systemBackground))
        }
        .background(Color(.systemBackground).ignoresSafeArea())
        .toolbar {
            ToolbarItemGroup(placement: .bottomBar) {
                HStack {
                    TabIcon(name: .Cards, badge: "10")
                    Spacer()
                    TabIcon(name: .Bonfire)
                    Spacer()
                    TabIcon(name: .Message, isActive: true)
                    Spacer()
                    TabIcon(name: .Profile)
                }
            }
        }
    }
}


#Preview {
    ContentView(chatViewModel: ChatsViewModel(chatService: MockChatService()), promptViewModel: PromptViewModel(promptService: MockPromptService()))
}







//
//  Chat.swift
//  Stroll
//
//  Created by Abhishek Saralaya on 26/09/25.
//
import SwiftUI

struct Chat: Identifiable, Hashable {
    var id: Int    
    let name: String
    let profileImage: String
    let message: String
    let time: String
    let messageType: MessageType
    let badge: String?
    let tag: String?
}

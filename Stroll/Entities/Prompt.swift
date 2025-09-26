//
//  Chat 2.swift
//  Stroll
//
//  Created by Abhishek Saralaya on 26/09/25.
//

import SwiftUI

struct Prompt: Identifiable, Hashable {
    var id: Int
    let name: String
    let question: String
    let image: String
    let highlight: Bool
}

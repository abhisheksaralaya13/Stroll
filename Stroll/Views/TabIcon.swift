//
//  TabIcon.swift
//  Stroll
//
//  Created by Abhishek Saralaya on 25/09/25.
//

import SwiftUI

struct TabIcon: View {
    var name: TabName
    private var icon: String {
        switch name {
        case .Cards:   return "cardIcon"
        case .Bonfire: return "bonfireIcon"
        case .Message: return "messageIcon"
        case .Profile: return "profilePhoto"
        }
    }
    var badge: String? = nil
    var isActive: Bool = false
    
    var body: some View {
        
        VStack(spacing: 2) {
            ZStack {
                if name == .Profile {
                    
                    if let uiImage = UIImage(named: "\(icon).jpg") {
                        
                        Image(uiImage: uiImage)
                            .resizable()
                            .clipShape(Circle())
                        .frame(width: 20, height: 20)
                                .font(.system(size: 20))
                                .foregroundColor(isActive ? Color(hex:" B5B2FF") : .gray)
                    }
                } else {
                    Image(icon)
                        .font(.system(size: 15))
                        .foregroundColor(isActive ? Color(hex:" B5B2FF") : .gray)
                }
                if let badge = badge {
                    Text(badge)
                        .font(.caption2)
                        .padding(4)
                        .background(Circle().fill(Color(hex:" B5B2FF")))
                        .foregroundColor(.white)
                        .offset(x: 12, y: -10)
                }
            }
            Text(name.rawValue)
                .font(.caption2)
                .foregroundColor(isActive ? Color(hex:" B5B2FF") : .gray)
        }
    }
}

#Preview {
    TabIcon(name: .Profile)
}

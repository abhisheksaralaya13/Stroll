//
//  CustomTable.swift
//  Stroll
//
//  Created by Abhishek Saralaya on 25/09/25.
//

import SwiftUI

struct CustomTabView: View {
    @State private var selectedTab: Int = 0
    let tabs = ["Chats", "Pending"]
    @Namespace private var animation
    
    var body: some View {
        HStack(spacing: 16) {   // spacing between tabs
            ForEach(tabs.indices, id: \.self) { index in
                Text(tabs[index])
                    .font(.system(size: 22, weight: .bold))
                    .foregroundColor(selectedTab == index ? .primary : .gray)
                    .background(
                        GeometryReader { geo in
                            if selectedTab == index {
                                Rectangle()
                                    .fill(.primary)
                                    .frame(width: geo.size.width - 10, height: 2)
                                    .offset(y: geo.size.height + 2)
                                    .matchedGeometryEffect(id: "underline", in: animation)
                            } else {
                                Rectangle()
                                    .fill(Color.clear)
                                    .frame(height: 2)
                            }
                        }
                    )
                    .onTapGesture {
                        withAnimation(.easeInOut) {
                            selectedTab = index
                        }
                    }
            }
            Spacer() // push everything to left
                .frame(maxWidth: .infinity)
        }
        .padding(.horizontal)
    }
}

#Preview {
    CustomTabView()
}

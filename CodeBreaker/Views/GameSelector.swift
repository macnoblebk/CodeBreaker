//
//  GameSelector.swift
//  CodeBreaker
//
//  Created by Mac-Noble Brako-Kusi on 4/7/26.
//

import SwiftUI

struct GameSelector: View {
    // MARK: Data Owned By Me
    @State private var games: [CodeBreaker] = []
    @State private var selection: CodeBreaker? = nil
    
    var body: some View {
        NavigationSplitView(columnVisibility: .constant(.all)) {
            GameList(selection: $selection)
                .navigationTitle(Text("Code Breaker"))
        } detail: {
            if let selection {
                CodeBreakerView(game: selection)
                   .navigationTitle(selection.name)
                   .navigationBarTitleDisplayMode(.inline)
            } else {
                Text("Select a game!")
            }
            
        }
        .navigationSplitViewStyle(.balanced)

        
    }
}

#Preview {
    GameSelector()
}

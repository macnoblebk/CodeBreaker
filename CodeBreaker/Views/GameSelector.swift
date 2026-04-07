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
    
    var body: some View {
        NavigationStack {
            List($games, id: \.pegChoices) { $game in
                NavigationLink {
                    CodeBreakerView(game: $game)
                } label: {
                    GameSummary(game: game)
                }
            }
            .listStyle(.plain)
        }
    
        .onAppear {
            games.append(CodeBreaker())
            games.append(CodeBreaker())
            games.append(CodeBreaker())
        }
    }
}

#Preview {
    GameSelector()
}

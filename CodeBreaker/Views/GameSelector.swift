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
        List(games, id: \.pegChoices) { game in
            VStack (alignment: .leading) {
                Text(game.name).font(.title)
                PegChooser(choices: game.pegChoices)
                    .frame(maxHeight: 50)
                Text("^[\(game.attempts.count) attempt](inflect: true)")
            }
    
        }
        .listStyle(.plain)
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

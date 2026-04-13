//
//  GameSummary.swift
//  CodeBreaker
//
//  Created by Mac-Noble Brako-Kusi on 4/7/26.
//

import SwiftUI

struct GameSummary: View {
    // MARK: Data Owned By Me
    let game: CodeBreaker
    
    var body: some View {
        VStack (alignment: .leading) {
            Text(game.name).font(.title)
            PegChooser(choices: game.pegChoices)
                .frame(maxHeight: 50)
            Text("^[\(game.attempts.count) attempt](inflect: true)")
        }
    }
}

#Preview(traits: .swiftData) {
    List {
        GameSummary(game: CodeBreaker())
    }
    
    List {
        GameSummary(game: CodeBreaker())
    }
    .listStyle(.plain)
}

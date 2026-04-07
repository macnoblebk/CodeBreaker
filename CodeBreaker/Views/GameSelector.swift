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
           List {
               ForEach(games) { game in
                   NavigationLink(value: game) {
                       GameSummary(game: game)
                   }
                   
                   NavigationLink(value: game.masterCode.pegs) {
                       Text("Cheat Code")
                   }
               }
               .onDelete { offsets in
                   games.remove(atOffsets: offsets)
               }
               .onMove { offsets, destinations in
                   games.move(fromOffsets: offsets, toOffset: destinations)
               }
           }
           .navigationDestination(for: CodeBreaker.self) { game in
                CodeBreakerView(game: game)
           }
           .navigationDestination(for: [Peg].self) { pegs in
               PegChooser(choices: pegs)
           }
            .listStyle(.plain)
            .toolbar {
                EditButton()
            }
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

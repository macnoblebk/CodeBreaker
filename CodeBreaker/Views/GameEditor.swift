//
//  GameEditor.swift
//  CodeBreaker
//
//  Created by Mac-Noble Brako-Kusi on 4/8/26.
//

import SwiftUI

struct GameEditor: View {
    @Bindable var game: CodeBreaker
    
    var body: some View {
        Form {
            Section("Name") {
                TextField("Name", text: $game.name)
            }
            Section("Pegs") {
                PegChoicesChooser(pegChoices: $game.pegChoices)
            }
        }
    }
}

#Preview {
    @Previewable var game = CodeBreaker()
    GameEditor(game: game)
        .onChange(of: game.name) {
            print("game name changed to \(game.name)")
        }
        .onChange(of: game.pegChoices) {
            print("game pegs changed to \(game.pegChoices)")
        }
}

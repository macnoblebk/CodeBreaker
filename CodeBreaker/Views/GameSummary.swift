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
    var size: Size = .regular
    
    enum Size {
        case compact
        case regular
        case large
        
        var larger: Size {
            switch self {
            case .compact: .regular
            default: .large
            }
        }
        
        var smaller: Size {
            switch self {
            case .large: .regular
            default: .compact
            }
        }
    }
    
    
    var body: some View {
        let layout = size == .compact ? AnyLayout(HStackLayout()) : AnyLayout(VStackLayout(alignment: .leading))
        layout {
            Text(game.name).font(size == .compact ? .body : .title)
            PegChooser(choices: game.pegChoices)
                .frame(maxHeight: size == .compact ? 30 : 50)
            if size == .large {
                Text("^[\(game.attempts.count) attempt](inflect: true)")
            }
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

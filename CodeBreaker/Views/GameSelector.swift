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
            List(selection: $selection) {
               ForEach(games) { game in
                   NavigationLink(value: game) {
                       GameSummary(game: game)
                   }
                   .contextMenu {
                       Button("Delete", systemImage: "minus.circle", role: .destructive) {
                           withAnimation{
                               games.removeAll{ $0 == game }
                           }
                       }
                   }
               }
               .onDelete { offsets in
                   games.remove(atOffsets: offsets)
               }
               .onMove { offsets, destinations in
                   games.move(fromOffsets: offsets, toOffset: destinations)
               }
           }
            .onChange(of: selection) {
                if let selection, !games.contains(selection) {
                    self.selection = nil
                }
            }
           .navigationTitle(Text("Code Breaker"))
            .listStyle(.plain)
            .toolbar {
                EditButton()
            }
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

        .onAppear {
            games.append(CodeBreaker())
            games.append(CodeBreaker())
            games.append(CodeBreaker())
            selection = games.first
        }
    }
}

#Preview {
    GameSelector()
}

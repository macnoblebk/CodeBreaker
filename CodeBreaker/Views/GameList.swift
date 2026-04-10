//
//  GameList.swift
//  CodeBreaker
//
//  Created by Mac-Noble Brako-Kusi on 4/8/26.
//

import SwiftUI

struct GameList: View {
    
    // MARK: Data Shared With Me
    @Binding var selection: CodeBreaker?
    
    
    // MARK: Data Owned By Me
    @State private var games: [CodeBreaker] = []
    @State private var gameToEdit: CodeBreaker?
    @State private var editingCopy: CodeBreaker?
    
    var body: some View {
        List(selection: $selection) {
           ForEach(games) { game in
               NavigationLink(value: game) {
                   GameSummary(game: game)
               }
               .contextMenu {
                   editButton(for: game) // edit a game
                   deleteButton(for: game)
               }
               .swipeActions(edge: .leading) {
                   editButton(for: game).tint(.accentColor)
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
        .listStyle(.plain)
        .toolbar {
            addButton
            EditButton() // editing the List of games
        }
        
        .onAppear {
                addSampleGames()
            }
    }
    
    func editButton(for game: CodeBreaker) -> some View {
        Button("Edit", systemImage: "pencil") {
            gameToEdit = game
        }
    }

    var addButton: some View {
        Button ("Add Game", systemImage: "plus") {
            gameToEdit = CodeBreaker()
        }
        .onChange(of: gameToEdit) {
            if let gameToEdit {
                editingCopy = CodeBreaker(name: gameToEdit.name, theme: gameToEdit.theme, pegCount: gameToEdit.theme.pegs.count)
            }
        }
        .sheet(isPresented: showGameEditor) { gameEditor }
    }
    
    @ViewBuilder
    var gameEditor: some View {
        if let gameToEdit, let editingCopy {
            GameEditor(game: editingCopy) {
                if let index = games.firstIndex(of: gameToEdit) {
                    games[index] = editingCopy
                } else {
                    games.insert(editingCopy, at: 0)
                }
            }
        }
    }

    var showGameEditor: Binding<Bool> {
        Binding<Bool>(
        get : {
            editingCopy != nil
        },
         set: { newValue in
             if !newValue {
                 gameToEdit = nil
                 editingCopy = nil
             }
        })
    }
    
    func deleteButton(for game: CodeBreaker) -> some View {
        Button("Delete", systemImage: "minus.circle", role: .destructive) {
            withAnimation{
                games.removeAll{ $0 == game }
            }
        }
    }
    
    func addSampleGames() {
        if games.isEmpty {
            games.append(CodeBreaker())
            games.append(CodeBreaker())
            games.append(CodeBreaker())
            selection = games.first
        }
    }
    
}

#Preview {
    @Previewable @State var selection: CodeBreaker?
    NavigationStack {
        GameList(selection: $selection)
    }
    
}

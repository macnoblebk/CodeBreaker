//
//  GameList.swift
//  CodeBreaker
//
//  Created by Mac-Noble Brako-Kusi on 4/8/26.
//

import SwiftUI
import SwiftData

struct GameList: View {
    // MARK: Data In
    @Environment(\.modelContext) var modelContext
    
    // MARK: Data Shared With Me
    @Binding var selection: CodeBreaker?
    @Query private var games: [CodeBreaker]

    
    
    // MARK: Data Owned By Me
    @State private var gameToEdit: CodeBreaker?
    @State private var editingCopy: CodeBreaker?
    
    init(sortBy: SortOption = .name, nameContains search: String = "", selection: Binding<CodeBreaker?>) {
        _selection = selection
        let predicate = #Predicate<CodeBreaker>{ game in
            search.isEmpty || game.name.localizedStandardContains(search)}
        switch sortBy {
        case .name: _games = Query(filter: predicate, sort: \CodeBreaker.name)
        case .recent: _games = Query(filter: predicate, sort: \CodeBreaker.lastAttemptDate, order: .reverse)
        }
        
    }
    
    enum SortOption: CaseIterable {
        case name
        case recent
        
        var title: String {
            switch self {
            case .name: return "Name"
            case .recent: return "Recent"
            }
        }
    }
    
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
               for offset in offsets {
                   modelContext.delete(games[offset])
               }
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
                if games.contains( gameToEdit) {
                    modelContext.delete(gameToEdit)
                }
                modelContext.insert(editingCopy)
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
                modelContext.delete(game)
            }
        }
    }
    
    func addSampleGames() {
        let fetchDescriptor = FetchDescriptor<CodeBreaker>()
        if let results = try? modelContext.fetchCount(fetchDescriptor), results == 0 {
            modelContext.insert(CodeBreaker())
            modelContext.insert(CodeBreaker())
            modelContext.insert(CodeBreaker())
        }
    }
    
}

#Preview(traits: .swiftData) {
    @Previewable @State var selection: CodeBreaker?
    NavigationStack {
        GameList(selection: $selection)
    }
    
}

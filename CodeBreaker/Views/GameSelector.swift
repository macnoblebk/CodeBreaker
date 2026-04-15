//
//  GameSelector.swift
//  CodeBreaker
//
//  Created by Mac-Noble Brako-Kusi on 4/7/26.
//

import SwiftUI

struct GameSelector: View {
    // MARK: Data Owned By Me
    @State private var sortOption: GameList.SortOption = .name
    @State private var selection: CodeBreaker? = nil
    @State private var search: String = ""
    
    var body: some View {
        NavigationSplitView(columnVisibility: .constant(.all)) {
            Picker("Sort By", selection: $sortOption.animation(.bouncy)) {
                ForEach(GameList.SortOption.allCases, id: \.self) { option in
                    Text("\(option.title)")
                }
            }
            .pickerStyle(.segmented)
            .padding(.horizontal)
            
            GameList(sortBy: sortOption, nameContains: search, selection: $selection)
                .navigationTitle(Text("Code Breaker"))
                .searchable(text: $search)
                .animation(.easeOut, value: search)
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

#Preview(traits: .swiftData) {
    GameSelector()
}

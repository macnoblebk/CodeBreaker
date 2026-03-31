//
//  MatchMarkers.swift
//  CodeBreaker
//
//  Created by Mac-Noble Brako-Kusi on 3/2/26.
//

/// Renders a compact grid of small circles that indicate how well a guess matched
/// the master code. Filled circles represent exact matches, outlined circles
/// represent inexact matches, and invisible circles represent no match.

import SwiftUI

struct MatchMarkers: View {
    // MARK: Data In
    let matches: [Match]
    
    
    // MARK: Body
    var body: some View {
        let codeLength = 4
        let rowsPerColumn = 2

        let padded = matches + Array(repeating: Match.nomatch, count: max(0, codeLength - matches.count))
        let columns = (padded.count + rowsPerColumn - 1) / rowsPerColumn
        
        HStack {
            ForEach(0..<columns, id: \.self) { col in
                VStack {
                    ForEach(0..<rowsPerColumn, id: \.self) { row in
                        let index = col * rowsPerColumn + row
                        if index < padded.count {
                            matchMarker(for: padded[index])
                        }
                    }
                }
            }
        }
    }
    
    func matchMarker(for match: Match) -> some View {
        Circle()
            .fill(match == .exact ? Color.primary : Color.clear)
            .strokeBorder(match != .nomatch ? Color.primary : Color.clear, lineWidth: 2)
            .aspectRatio(1, contentMode: .fit)
    }
}

private struct MatchMarkersPreviewRow: View {
    var pegCount: Int
    var matches: [Match]

    var body: some View {
        HStack {
            ForEach(0..<pegCount, id: \.self) { _ in
                Circle()
                    .aspectRatio(1, contentMode: .fit)
            }
            MatchMarkers(matches: matches)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }
}

#Preview {
    VStack() {
        MatchMarkersPreviewRow(pegCount: 3, matches: [.exact, .inexact, .inexact]).padding()
        MatchMarkersPreviewRow(pegCount: 3, matches: [.exact]).padding()
        MatchMarkersPreviewRow(pegCount: 4, matches: [.exact, .exact, .inexact, .inexact]).padding()
        MatchMarkersPreviewRow(pegCount: 4, matches: [.exact, .exact, .inexact]).padding()
        MatchMarkersPreviewRow(pegCount: 4, matches: [.exact, .inexact]).padding()
        MatchMarkersPreviewRow(pegCount: 6, matches: [.exact, .exact, .exact, .inexact, .nomatch, .nomatch]).padding()
        MatchMarkersPreviewRow(pegCount: 6, matches: [.exact, .exact, .exact, .inexact, .inexact, .inexact]).padding()
        MatchMarkersPreviewRow(pegCount: 5, matches: [.exact, .exact, .inexact, .inexact, .inexact, .nomatch]).padding()
        MatchMarkersPreviewRow(pegCount: 5, matches: [.exact, .inexact, .inexact, .nomatch, .nomatch]).padding()
    }
    
}

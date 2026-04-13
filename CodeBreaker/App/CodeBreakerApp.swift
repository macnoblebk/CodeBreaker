//
//  CodeBreakerApp.swift
//  CodeBreaker
//
//  Created by Mac-Noble Brako-Kusi on 3/2/26.
//

import SwiftUI
import SwiftData

/// The main entry point for the CodeBreaker app. Launches the game in a `WindowGroup`.
@main
struct CodeBreakerApp: App {
    var body: some Scene {
        WindowGroup {
            GameSelector()
                .modelContainer(for: CodeBreaker.self)
        }
    }
}

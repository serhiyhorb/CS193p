//
//  projectApp.swift
//  project
//
//  Created by Arseniy on 03.08.2026.
//

import SwiftUI
import SwiftData

@main
struct projectApp: App {
    var body: some Scene {
        WindowGroup {
            GameChooser()
                .modelContainer(for: CodeBreaker.self)
        }
    }
}

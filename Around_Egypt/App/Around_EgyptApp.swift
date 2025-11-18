//
//  Around_EgyptApp.swift
//  Around_Egypt
//
//  Created by Ragy Bahgat on 17/11/2025.
//

import SwiftUI

@main
struct Around_EgyptApp: App {
    
    init() {
        _ = DependencyContainer.shared
    }
    
    var body: some Scene {
        WindowGroup {
            HomeScreen()
        }
    }
}

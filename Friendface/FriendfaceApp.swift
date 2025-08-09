//
//  FriendfaceApp.swift
//  Friendface
//
//  Created by Aleksandr Zhazhoyan on 09.08.2025.
//

import SwiftData
import SwiftUI

@main
struct FriendfaceApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .modelContainer(for: [User.self, Friend.self])
    }
}

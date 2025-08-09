//
//  ContentView.swift
//  Friendface
//
//  Created by Aleksandr Zhazhoyan on 09.08.2025.
//

import SwiftData
import SwiftUI

struct ContentView: View {
    @Environment(\.modelContext) var modelContext
    @Query(sort: \User.name) var users: [User]
    
    @State private var loading = false
    
    var body: some View {
        NavigationStack {
            Group {
                if loading {
                    VStack {
                        ProgressView("Loading users...")
                            .progressViewStyle(.circular)
                            .padding()
                        Text("Please wait while we fetch data")
                            .foregroundStyle(.secondary)
                            .font(.subheadline)
                    }
                } else {
                    List(users) { user in
                        NavigationLink(destination: DetailView(user: user)) {
                            VStack(alignment: .leading) {
                                Text(user.name)
                                    .font(.headline)
                                Text(user.isActive ? "Active" : "Inactive")
                                    .foregroundStyle(user.isActive ? .green : .red)
                                    .font(.subheadline)
                            }
                        }
                    }
                }
            }
            .navigationTitle("Users")
            .task {
                if users.isEmpty {
                    loading = true
                    await loadData()
                    loading = false
                }
            }
        }
    }
    
    func loadData() async {
        guard let url = URL(string: "https://www.hackingwithswift.com/samples/friendface.json") else { return }
        
        do {
            let (data, _) = try await URLSession.shared.data(from: url)
            let decoder = try JSONDecoder().decode([User].self, from: data)
            
            for user in decoder {
                modelContext.insert(user)
            }
        } catch {
            print("Failed to load data: \(error.localizedDescription)")
        }
    }
}

#Preview {
    ContentView()
}

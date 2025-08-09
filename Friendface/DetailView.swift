//
//  DetailView.swift
//  Friendface
//
//  Created by Aleksandr Zhazhoyan on 09.08.2025.
//

import SwiftData
import SwiftUI

struct DetailView: View {
    let user: User
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading) {
                Text(user.name)
                    .font(.largeTitle)
                    .bold()
                
                Text("Age: \(user.age)")
                Text("Company: \(user.company)")
                Text("Email: \(user.email)")
                Text("Address: \(user.address)")
                
                Divider()
                
                Text("About")
                    .font(.headline)
                Text(user.about)
                
                Divider()
                
                Text("Friends")
                    .font(.headline)
                ForEach(user.friends) { friend in
                    Text(friend.name)
                }
            }
            .padding()
        }
        .navigationTitle(user.name)
        .navigationBarTitleDisplayMode(.inline)
    }
}

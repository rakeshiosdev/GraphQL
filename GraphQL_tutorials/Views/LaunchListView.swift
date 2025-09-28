//
//  LaunchListView.swift
//  GraphQL_tutorials
//
//  Created by Rakesh's MacBook on 28/09/25.
//

import SwiftUI

struct LaunchListView: View {
    @StateObject private var viewModel = LaunchListViewModel()

    var body: some View {
        NavigationView {
            List(viewModel.launches) { launch in
                VStack(alignment: .leading) {
                    Text("🚀 Launch ID: \(launch.id)")
                        .font(.headline)
                    Text("Site: \(launch.site)")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                }
            }
            .navigationTitle("Launches")
            .onAppear {
                viewModel.fetchLaunches()
            }
        }
    }
}


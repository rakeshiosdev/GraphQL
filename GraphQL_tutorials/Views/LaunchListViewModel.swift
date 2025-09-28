//
//  LaunchListViewModel.swift
//  GraphQL_tutorials
//
//  Created by Rakesh's MacBook on 28/09/25.
//

import SwiftUI
import Apollo
import MySchema
import Combine


struct Launch: Identifiable {
    let id: String
    let site: String
}

struct ErrorWrapper: Identifiable {
    var id = UUID()
    var message: String
}

@MainActor
final class LaunchListViewModel: ObservableObject {
    @Published var launches: [Launch] = []
    @Published var errorMessage: ErrorWrapper?
    
    func fetchLaunches() {
        
        ApolloManager.shared.client.fetch(query: LaunchListQuery()) { [weak self] result in
            switch result {
            case .success(let graphQLResult):
                if let launchData = graphQLResult.data?.launches.launches {
                    // Map GraphQL objects to Launch structs
                    self?.launches = launchData.compactMap { launch in
                        guard let id = launch?.id else { return nil }
                        return Launch(id: id, site: launch?.site ?? "Unknown")
                    }
                } else if let errors = graphQLResult.errors {
                    self?.errorMessage?.message = errors.map(\.localizedDescription).joined(separator: "\n")
                }
                
            case .failure(let error):
                self?.errorMessage?.message = error.localizedDescription
            }
        }
    }
}


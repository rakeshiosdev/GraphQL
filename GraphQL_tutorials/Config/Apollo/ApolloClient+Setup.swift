//
//  ApolloClient+Setup.swift
//  GraphQL_tutorials
//
//  Created by Rakesh's MacBook on 28/09/25.
//

import Foundation
import Apollo

class ApolloManager {
    static let shared = ApolloManager()
    let client: ApolloClient

       private init() {
           let url = URL(string: "https://apollo-fullstack-tutorial.herokuapp.com/graphql")!
           client = ApolloClient(url: url)
       }
}

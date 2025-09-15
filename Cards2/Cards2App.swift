//
//  Cards2App.swift
//  Cards2
//
//  Created by Gwyn Vaz on 9/14/25.
//

import SwiftUI

@main
struct Cards2App: App {
    @StateObject var store = CardStore(defaultData: true)
    
    var body: some Scene {
        WindowGroup { 
            CardsListView()
                .environmentObject(store)
        }
    }
}

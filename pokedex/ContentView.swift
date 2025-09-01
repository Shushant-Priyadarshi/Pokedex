//
//  ContentView.swift
//  pokedex
//
//  Created by Shushant  on 31/08/25.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        ZStack {
           HomeView()
                .preferredColorScheme(.dark)
        }
        
    }
}

#Preview {
    ContentView()
}

//
//  pokedexApp.swift
//  pokedex
//
//  Created by Shushant  on 31/08/25.
//

import SwiftUI
import SDWebImageSwiftUI
import SDWebImageSVGCoder

@main
struct pokedexApp: App {
    init(){
        let svgCoder = SDImageSVGCoder.shared
        SDImageCodersManager.shared.addCoder(svgCoder)
    }
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}

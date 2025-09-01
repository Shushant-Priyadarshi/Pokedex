//
//  PokemonCardView.swift
//  pokedex
//
//  Created by Shushant  on 01/09/25.
//

import SwiftUI
import SDWebImageSwiftUI


struct PokemonCardView: View {
    let pokemon: PokemonCard
    
    var body: some View {
       
        
        ZStack{
            VStack(alignment: .leading){
                Text(pokemon.name.capitalized)
                    .font(.system(size: 20, weight:.semibold, design: .rounded))
                    .foregroundStyle(.white)
                    .padding(.top, 20)
                    .padding(.leading)
                
                HStack{
                    Text(pokemon.type.capitalized)
                        .font(.system(size: 16, weight: .medium, design: .rounded))
                        .foregroundStyle(.white)
                        .padding(.horizontal, 16)
                        .padding(.vertical,8)
                        .overlay(
                            RoundedRectangle(cornerRadius: 14)
                                .fill(Color.white.opacity(0.2))
                        )
                        .frame(width: 100, height: 24)

                    if let urlString = pokemon.imageUrl,
                       !urlString.isEmpty,
                       let url = URL(string: urlString) {
                        
                        WebImage(url: url)
                            .resizable()
                            .scaledToFit()
                            .frame(width: 68, height: 68)
                            .padding([.bottom, .trailing], 4)
                        
                    } else {
                        Image("pokeball")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 68, height: 68)
                            .padding([.bottom, .trailing], 4)
                    }

                  
                    
                }
                
            }
        }
        // each cared's background and design
        .background(pokemon.type.pokemonColor)
                .clipShape(RoundedRectangle(cornerRadius: 30))
                    .padding(.all, 6)
                    .clipShape(RoundedRectangle(cornerRadius: 30))
                    .shadow(color: .black.opacity(0.4), radius: 8, x: 8, y: 8)
                    .shadow(color: .white.opacity(0.2), radius: 10, x: -10, y: -10)
                  
    }
}

// MARK: - Card Color by Type
extension String {
    var pokemonColor: Color {
        switch self.lowercased() {
        case "normal":   return Color.gray.opacity(0.4)
        case "fire":     return Color.red.opacity(0.6)
        case "water":    return Color.blue.opacity(0.6)
        case "electric": return Color.yellow.opacity(0.6)
        case "grass":    return Color.green.opacity(0.6)
        case "ice":      return Color.cyan.opacity(0.6)
        case "fighting": return Color.orange.opacity(0.6)
        case "poison":   return Color.purple.opacity(0.6)
        case "ground":   return Color.brown.opacity(0.6)
        case "flying":   return Color.indigo.opacity(0.6)
        case "psychic":  return Color.pink.opacity(0.6)
        case "bug":      return Color.green.opacity(0.5)
        case "rock":     return Color.brown.opacity(0.6)
        case "ghost":    return Color.indigo.opacity(0.6)
        case "dragon":   return Color.purple.opacity(0.6)
        case "dark":     return Color.black.opacity(0.5)
        case "steel":    return Color.gray.opacity(0.6)
        case "fairy":    return Color.pink.opacity(0.5)
        default:         return Color.gray.opacity(0.3) // fallback
        }
    }
}


#Preview(traits: .sizeThatFitsLayout){
    PokemonCardView(
        pokemon:PokemonCard(
            pokeNumber: 10,
            name: "meoth",
            type: "normal",
            weight:45,
            height: 45,
            imageUrl: "https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/dream-world/235.svg")
    )
}
